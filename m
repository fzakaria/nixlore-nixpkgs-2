From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 14:46:10 +0000
Message-ID: <106822.rc822725398@nixpkgs.nixlore.dev>
In-Reply-To: <106822.rc822136702@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.rc822136702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r822725398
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

not sure that'd be a good idea. of all of these tools we only use patchmatrix and have very little (if any) experience with music in general.
