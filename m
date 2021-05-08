From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.b2sdk: 1.6.0 -> 1.7.0
Date: Sat, 08 May 2021 01:37:22 +0000
Message-ID: <122138.rc628660553@nixpkgs.nixlore.dev>
In-Reply-To: <122138.patch.21e0036ad3fa@nixpkgs.nixlore.dev>
References: <122138@nixpkgs.nixlore.dev> <122138.patch.21e0036ad3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122138#discussion_r628660553
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -491,6 +491,8 @@ in {
>  
>    arrow = callPackage ../development/python-modules/arrow { };
>  
> +  arrow_0 = callPackage ../development/python-modules/arrow/2.nix { };

Huh. Why is this arrow/2.nix rather than e.g. arrow/0.nix...

@FRidh who added this in #117452 (see #117227)
