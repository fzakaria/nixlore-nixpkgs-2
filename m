From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a4term: rename package to `a4`
Date: Fri, 06 Oct 2023 22:54:27 +0000
Message-ID: <259018.rc1349378032@nixpkgs.nixlore.dev>
In-Reply-To: <259018.patch.996101fd99ca@nixpkgs.nixlore.dev>
References: <259018@nixpkgs.nixlore.dev> <259018.patch.996101fd99ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259018#discussion_r1349378032
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7650,8 +7650,6 @@ with pkgs;
>  
>    dvtm-unstable = callPackage ../tools/misc/dvtm/unstable.nix { };
>  
> -  a4term = callPackage ../tools/misc/a4term { };

Remember to add a throw entry on aliases.nix
