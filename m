From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:53:43 +0000
Message-ID: <141883.rc730286605@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.6b318738a3f3@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.6b318738a3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730286605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/fetch.sh b/pkgs/development/libraries/qt-6/6.2/fetch.sh
> @@ -0,0 +1,2 @@
> +WGET_ARGS=( http://download.qt.io/official_releases/qt/6.2/6.2.0/submodules/ \
> +            -A '*.tar.xz' )

```suggestion
WGET_ARGS=( http://download.qt.io/official_releases/qt/6.2/6.2.0/submodules/ -A '*.tar.xz' )
```
