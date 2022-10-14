From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Fri, 14 Oct 2022 02:51:37 +0000
Message-ID: <195371.rc995290631@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc994067964@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc994067964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r995290631
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -203,6 +203,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
>  
> +  qtgreet = callPackage ../os-specific/linux/qtgreet/default.nix { };

> Because that's where all the other greeters are too. (See the change in all-packages.nix.)

Good to know. I will move them for a more appropriate place.

> I don't have any other systems I could test this on. I can't maintain the package for them.

You are not understanding the point here. 

The `os-specific` directory should have only softwares strongly tied to an operating system.

This is not a folder for _I don't have a RISC-V 128 bits running NetBSD_. The _I don't have a RISC-V 128 bits running NetBSD_ info is meant to be put on `meta.platforms`.

> If someone comes around and validates the package on other systems, moving the files and changing supported platforms are trivial changes.

Ok then.
