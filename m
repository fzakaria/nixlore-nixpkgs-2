From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add headphones-toolbox to nixpkgs
Date: Wed, 06 Sep 2023 20:21:16 +0000
Message-ID: <253680.rc1317792025@nixpkgs.nixlore.dev>
In-Reply-To: <253680.patch.afc4e83f6caa@nixpkgs.nixlore.dev>
References: <253680@nixpkgs.nixlore.dev> <253680.patch.afc4e83f6caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253680#discussion_r1317792025
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/headphones-toolbox/default.nix b/pkgs/applications/audio/headphones-toolbox/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/george-norton/headphones-toolbox/releases/download/headphones-toolbox-beta-v4r2/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
> +    hash = "sha256-r+ybcD6koSIJ/6cck3RNXmf758sRnhS1Y4kaYCNbveA=";
> +  };
> +
> +  unpackCmd = ''
> +    dpkg-deb -x $curSrc source
> +  '';

```suggestion
```
