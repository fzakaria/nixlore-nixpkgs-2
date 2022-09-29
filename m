From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ehtim: init at 1.2.4
Date: Thu, 29 Sep 2022 06:02:18 +0000
Message-ID: <193259.rc983096608@nixpkgs.nixlore.dev>
In-Reply-To: <193259.rc982914969@nixpkgs.nixlore.dev>
References: <193259@nixpkgs.nixlore.dev> <193259.rc982914969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193259#discussion_r983096608
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ehtim/default.nix b/pkgs/development/python-modules/ehtim/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "achael";
> +    repo = "eht-imaging";
> +    rev = "v${version}";
> +    sha256 = "ZeacOUve1QHX4Ei61GHEMtbqyfOV7Cj9q7+sH/lQR+w=";
> +  };
> +  patches = [ ./silence.patch ];

The reason was that it is not common that python packages print a greeting when being imported. But it is probably something that I should rather discuss with upstream.
