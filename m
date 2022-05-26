From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-qt: add support for qt6 applications
Date: Thu, 26 May 2022 13:21:50 +0000
Message-ID: <174218.rc882664324@nixpkgs.nixlore.dev>
In-Reply-To: <174218.rc882659737@nixpkgs.nixlore.dev>
References: <174218@nixpkgs.nixlore.dev> <174218.rc882659737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174218#discussion_r882664324
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -8,6 +8,7 @@
>  , libxcb
>  , libXdmcp
>  , qtbase
> +, qt6

We do have `qt6Packages`
