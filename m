From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Tue, 08 Mar 2022 22:43:06 +0000
Message-ID: <106822.rc822136702@nixpkgs.nixlore.dev>
In-Reply-To: <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r822136702
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23108,7 +23108,18 @@ in
>  
>    espeakedit = callPackage ../applications/audio/espeak/edit.nix { };
>  
> -  eteroj.lv2 = libsForQt5.callPackage ../applications/audio/eteroj.lv2 { };

this is not great for people upgrading from older nixpkgs versions. ideally we'd add an alias documenting that eteroj was moved, but since it's only shortened its own attrpath that would be difficult. :confused: one more argument for putting this into a package set.

the folder referenced here should also be deleted.
