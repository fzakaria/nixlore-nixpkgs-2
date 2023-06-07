From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6ct: init at 0.8
Date: Wed, 07 Jun 2023 09:22:02 +0000
Message-ID: <220054.rc1221245243@nixpkgs.nixlore.dev>
In-Reply-To: <220054.rc1219962105@nixpkgs.nixlore.dev>
References: <220054@nixpkgs.nixlore.dev> <220054.rc1219962105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220054#discussion_r1221245243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1410,6 +1410,7 @@ mapAliases ({
>    qt514 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream and have been removed";  # Added 2022-11-24
>    qt515 = qt5;  # Added 2022-11-24
>    qt5ct = libsForQt5.qt5ct; # Added 2021-12-27
> +  qt6ct = qt6Packages.qt6ct; # Added 2023-03-07

I don't know either of your questions, aliases should only be added if packages are renamed to prevent evaluation errors for end users. Adding aliases for completeness is not done. Aliases are not allowed to be used in nixpkgs.
