From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Thu, 13 Oct 2022 08:11:03 +0000
Message-ID: <195371.rc994305052@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc994067964@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc994067964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r994305052
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -203,6 +203,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
>  
> +  qtgreet = callPackage ../os-specific/linux/qtgreet/default.nix { };

Because that's where all the other greeters are too. (See the change in all-packages.nix.)

I don't have any other systems I could test this on. I can't maintain the package for them. It'd be disingenuous to claim they're supported.  
If someone comes around and validates the package on other systems, moving the files and changing supported platforms are trivial changes.
