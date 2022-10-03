From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src-cli: init at 4.0.0
Date: Mon, 03 Oct 2022 12:54:18 +0000
Message-ID: <194187.rc985748684@nixpkgs.nixlore.dev>
In-Reply-To: <194187.patch.21c3a4971e40@nixpkgs.nixlore.dev>
References: <194187@nixpkgs.nixlore.dev> <194187.patch.21c3a4971e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194187#discussion_r985748684
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/src-cli/default.nix b/pkgs/development/tools/misc/src-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-cd96ddFtPOMATI0MEMFH399/y7SZeASetVhvRt0P38A=";
> +  };
> +
> +  vendorSha256 = "sha256-ll/Q7hZJngOGG/Jl79KvEIHQ+ARDxFD7KHY3nSokRi0=";
> +
> +  subPackages = [ "cmd/src" ];
> +
> +  CGO_ENABLED = 0;

If i recall correctly this has the same result, but looks a bit nicer
```suggestion
  CGO_ENABLED = false;
```
