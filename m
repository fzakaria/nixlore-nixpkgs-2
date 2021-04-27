From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyu2f: 0.1.4 -> 0.1.5a
Date: Tue, 27 Apr 2021 19:17:09 +0000
Message-ID: <120904.rc621522853@nixpkgs.nixlore.dev>
In-Reply-To: <120904.rc621512711@nixpkgs.nixlore.dev>
References: <120904@nixpkgs.nixlore.dev> <120904.rc621512711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120904#discussion_r621522853
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
> @@ -1,34 +1,35 @@
> [...]
> -  postPatch = lib.optionalString stdenv.isLinux ''
> -    rm pyu2f/tests/hid/macos_test.py
> -  '';
> -
>    propagatedBuildInputs = [ six ];
>  
> -  checkInputs = [ pytest mock pyfakefs unittest2 ];
> +  checkInputs = [ mock pyfakefs pytest unittest2 ];

Addressed in 16c8941c1325a7d61f0ca2258b0b484f854055bb
