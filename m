From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-qt: add support for qt6 applications
Date: Thu, 26 May 2022 13:18:12 +0000
Message-ID: <174218.rc882659737@nixpkgs.nixlore.dev>
In-Reply-To: <174218.patch.e6b6a9d2a2df@nixpkgs.nixlore.dev>
References: <174218@nixpkgs.nixlore.dev> <174218.patch.e6b6a9d2a2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174218#discussion_r882659737
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -8,6 +8,7 @@
>  , libxcb
>  , libXdmcp
>  , qtbase
> +, qt6

Is there something like`libsForQt6` so that we can use qtbase directly and replace `libsForQt5.callPackage` in `top-level/all-packages` or pass both `libsForQt5` and `libsForQt6` as arguments.
