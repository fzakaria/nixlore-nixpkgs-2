From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/environment:_drop_QT=5FPLUGIN=5FPATH_for_?= =?utf-8?q?qt4_and_kde4_as_they_has_b=E2=80=A6?=
Date: Wed, 13 Sep 2023 14:34:26 +0000
Message-ID: <254833.rc1324614075@nixpkgs.nixlore.dev>
In-Reply-To: <254833.patch.1ae69c584269@nixpkgs.nixlore.dev>
References: <254833@nixpkgs.nixlore.dev> <254833.patch.1ae69c584269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254833#discussion_r1324614075
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -38,7 +38,6 @@ in
>        { PATH = [ "/bin" ];
>          INFOPATH = [ "/info" "/share/info" ];
>          KDEDIRS = [ "" ];
> -        QT_PLUGIN_PATH = [ "/lib/qt4/plugins" "/lib/kde4/plugins" ];
>          QTWEBKIT_PLUGIN_PATH = [ "/lib/mozilla/plugins/" ];

I tried remove both 40 & 41 lines, and   log out  then log in again,  and  everything seems works well till now.
