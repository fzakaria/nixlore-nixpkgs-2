From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 23:56:58 +0000
Message-ID: <186689.rc950762900@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749211@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950762900
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
> @@ -26,6 +29,57 @@ else
> [...]
> +QMAKE=@dev@/bin/qmake
> +export QMAKE
> +
> +QMAKEPATH=
> +export QMAKEPATH
> +
> +QMAKEMODULES=
> +export QMAKEMODULES

Looks like shellcheck prefers separate export/assignment in some cases
