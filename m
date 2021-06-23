From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snakemake: 6.0.5 -> 6.5.0
Date: Wed, 23 Jun 2021 14:35:16 +0000
Message-ID: <127829.rc657165411@nixpkgs.nixlore.dev>
In-Reply-To: <127829.rc656999432@nixpkgs.nixlore.dev>
References: <127829@nixpkgs.nixlore.dev> <127829.rc656999432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127829#discussion_r657165411
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # tests are missing from the PyPi tarball
> +  src = fetchFromGitHub {
> +    owner = "glenfant";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-uXJUA70JOGWT2NmS6S7fPrTWAJZ0mZ/hICahIUzjfbw=";
> +  };
> +

This is wrong, there are tests
