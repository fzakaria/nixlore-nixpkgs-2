From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Sun, 21 Mar 2021 22:40:46 +0000
Message-ID: <116367.rc598349803@nixpkgs.nixlore.dev>
In-Reply-To: <116367.rc598252253@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.rc598252253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r598349803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -0,0 +1,36 @@
> +lib: self: super:
> +
> +with self;
> +
> +let
> +  # Removing recurseForDerivation prevents derivations of aliased attribute
> +  # set to appear while listing all the packages available.
> +  removeRecurseForDerivations = alias: removeAttrs alias [ "recurseForDerivations" ];

I used the variant that is used in aliases.nix because I don't fully understand this part to be honest.
