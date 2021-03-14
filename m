From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Move TODO aliases to aliases.nix
Date: Sun, 14 Mar 2021 19:05:36 +0000
Message-ID: <116335.rc593945905@nixpkgs.nixlore.dev>
In-Reply-To: <116335.patch.3453b89f4bba@nixpkgs.nixlore.dev>
References: <116335@nixpkgs.nixlore.dev> <116335.patch.3453b89f4bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116335#discussion_r593945905
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/akonadi/default.nix b/pkgs/applications/kde/akonadi/default.nix
> @@ -2,8 +2,8 @@
>    mkDerivation, lib, kdepimTeam,
>    extra-cmake-modules, shared-mime-info, qtbase, accounts-qt,
>    boost, kaccounts-integration, kcompletion, kconfigwidgets, kcrash, kdbusaddons,
> -  kdesignerplugin, ki18n, kiconthemes, kio, kitemmodels, kwindowsystem, mysql, qttools,

You should cc the `mysql/mariadb/akonadi/kde` maintainers here to ask about this name change as this breaks `akonadio.override { mysql = foo; }`
