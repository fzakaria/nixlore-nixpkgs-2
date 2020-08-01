From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulture: init at 1.6
Date: Sat, 01 Aug 2020 22:37:50 +0000
Message-ID: <94396.rc464007087@nixpkgs.nixlore.dev>
In-Reply-To: <94396.rc464006326@nixpkgs.nixlore.dev>
References: <94396@nixpkgs.nixlore.dev> <94396.rc464006326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94396#discussion_r464007087
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7697,6 +7697,7 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  vulture = callPackage ../development/python-modules/vulture { };

Fixed in 0674589.
