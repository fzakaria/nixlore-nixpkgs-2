From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Sun, 08 Jan 2023 18:57:09 +0000
Message-ID: <179752.rc1064187417@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc1062936303@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc1062936303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1064187417
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readstat/default.nix b/pkgs/development/libraries/readstat/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "WizardMac";
> +    repo = "ReadStat";
> +    rev = "v${version}";
> +    sha256 = "sha256-xB8GPdasqmbVtMAvirsiGyv/ncTRvRo2GdYHWAimBOQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook

readstat seems to have already been added to nixpkgs
