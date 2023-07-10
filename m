From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 00:28:02 +0000
Message-ID: <238378.rc1257585606@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1257585606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41283,4 +41283,12 @@ with pkgs;
> [...]
> +
> +  libvoikko = callPackage ../development/libraries/libvoikko { };
> +
> +  hfst = callPackage ../development/libraries/hfst { };
> +
> +  omorfi = callPackage ../applications/misc/omorfi { };
> +
> +  hfst-ospell = callPackage ../applications/misc/hfst-ospell { };

Please sort these into fitting categories
