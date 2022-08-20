From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 22:22:22 +0000
Message-ID: <186689.rc950749211@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950749211
X-GitHub-Login: SuperSandro2000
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

```suggestion
export QMAKE=@dev@/bin/qmake
export QMAKEPATH=
export QMAKEMODULES=
```
Why are we not doing this?
