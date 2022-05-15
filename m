From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redli: init at 0.5.2
Date: Sun, 15 May 2022 21:10:34 +0000
Message-ID: <156740.rc873227066@nixpkgs.nixlore.dev>
In-Reply-To: <156740.patch.a504cc120400@nixpkgs.nixlore.dev>
References: <156740@nixpkgs.nixlore.dev> <156740.patch.a504cc120400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156740#discussion_r873227066
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/redli/default.nix b/pkgs/tools/networking/redli/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-bR02R9M3041oNUEQId1zgAxMNPyXXQNAYEyE/XIDdPE=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "Redli - A humane alternative to the Redis-cli and TLS";

# 
```suggestion
    description = "A humane alternative to the Redis-cli and TLS";
```
Small nitpick, the description shouldn't start with the package name
