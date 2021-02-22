From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jabberbot: remove
Date: Mon, 22 Feb 2021 01:31:26 +0000
Message-ID: <113931.rc579903343@nixpkgs.nixlore.dev>
In-Reply-To: <113931.patch.e81a4170bd0b@nixpkgs.nixlore.dev>
References: <113931@nixpkgs.nixlore.dev> <113931.patch.e81a4170bd0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113931#discussion_r579903343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3291,8 +3291,6 @@ in {
>  
>    j2cli = callPackage ../development/python-modules/j2cli { };
>  
> -  jabberbot = callPackage ../development/python-modules/jabberbot { };

Why are we not adding aliases for python packages?
