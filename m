From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headphones-toolbox: init at 0.0.3
Date: Mon, 11 Sep 2023 19:22:42 +0000
Message-ID: <254611.rc1321980131@nixpkgs.nixlore.dev>
In-Reply-To: <254611.patch.abe6f8430289@nixpkgs.nixlore.dev>
References: <254611@nixpkgs.nixlore.dev> <254611.patch.abe6f8430289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254611#discussion_r1321980131
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
> @@ -0,0 +1,50 @@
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
