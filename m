From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Thu, 28 Nov 2024 09:36:22 +0000
Message-ID: <258143.rc1861825076@nixpkgs.nixlore.dev>
In-Reply-To: <258143.r2467365271@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.r2467365271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1861825076
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -259,6 +259,8 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
>  
>    qscintilla = callPackage ../development/libraries/qscintilla { };
>  
> +  qtspell = callPackage ../development/libraries/qtspell { };

move to `qt6-packages.nix`
