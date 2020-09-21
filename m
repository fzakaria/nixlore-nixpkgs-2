From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxnat: init at 1.3
Date: Mon, 21 Sep 2020 18:27:11 +0000
Message-ID: <89963.rc492262155@nixpkgs.nixlore.dev>
In-Reply-To: <89963.rc492257091@nixpkgs.nixlore.dev>
References: <89963@nixpkgs.nixlore.dev> <89963.rc492257091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89963#discussion_r492262155
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5906,6 +5906,8 @@ in {
>      });
>    in if isPy3k then pyxattr' else pyxattr_2;
>  
> +  pyxnat = callPackage ../development/python-modules/pyxnat { };
> +
>    pyx = callPackage ../development/python-modules/pyx { };
>  
>    pyxdg = callPackage ../development/python-modules/pyxdg { };

Is it OK if I move `pyx` slightly?
