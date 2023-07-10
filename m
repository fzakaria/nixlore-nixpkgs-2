From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 12:26:08 +0000
Message-ID: <238378.rc1258174049@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1257585606@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1257585606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1258174049
X-GitHub-Login: Lurkki14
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

What would be the fitting categories? Should they all be under `development/libraries/`?
