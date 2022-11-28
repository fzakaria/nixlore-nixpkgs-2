From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop Qt5 < 5.15
Date: Mon, 28 Nov 2022 09:51:11 +0000
Message-ID: <202661.rc1033329981@nixpkgs.nixlore.dev>
In-Reply-To: <202661.patch.06624cd934e1@nixpkgs.nixlore.dev>
References: <202661@nixpkgs.nixlore.dev> <202661.patch.06624cd934e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202661#discussion_r1033329981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1266,6 +1269,9 @@ mapAliases ({
>    qr-filetransfer = throw ''"qr-filetransfer" has been renamed to "qrcp"''; # Added 2020-12-02
>    qshowdiff = throw "'qshowdiff' (Qt4) is unmaintained and not been updated since its addition in 2010"; # Added 2022-06-14
>    qt-3 = throw "qt-3 has been removed from nixpkgs, as it's unmaintained and insecure"; # Added 2021-02-15
> +  qt512 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream";  # Added 2022-11-24
> +  qt514 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream";  # Added 2022-11-24

same here
