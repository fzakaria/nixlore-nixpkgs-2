From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faraday: init at 0.2.3
Date: Mon, 10 May 2021 22:36:42 +0000
Message-ID: <122477.rc629726553@nixpkgs.nixlore.dev>
In-Reply-To: <122477@nixpkgs.nixlore.dev>
References: <122477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122477#discussion_r629726553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/faraday.nix b/pkgs/applications/blockchains/faraday.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "faraday";
> +    rev = "v${version}";
> +    sha256 = "16cqaslsbwda23b5n0sfppybd3ma4ch545100ydxrwac4zhrq4kq";
> +  };
> +
> +  vendorSha256 = "1hh99nfprlmhkc36arg3w1kxby59i2l7n258cp40niv7bjn37hrq";
> +
> +  subPackages = ["cmd/frcli" "cmd/faraday"];

```suggestion
  subPackages = [ "cmd/frcli" "cmd/faraday" ];
```
