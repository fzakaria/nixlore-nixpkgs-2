From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 22:42:53 +0000
Message-ID: <107836.rc549508811@nixpkgs.nixlore.dev>
In-Reply-To: <107836.rc549500547@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.rc549500547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549508811
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pure-maps/0001-Do-not-use-QT_HOST_BINS-to-find-lconvert-as-it-is-pa.patch b/pkgs/applications/misc/pure-maps/0001-Do-not-use-QT_HOST_BINS-to-find-lconvert-as-it-is-pa.patch
> @@ -0,0 +1,26 @@
> [...]
> +index 61cff82f..97515eb6 100644
> +--- a/pure-maps.pro
> ++++ b/pure-maps.pro
> +@@ -139,7 +139,7 @@ routers.path = $$DATADIR/routers
> + INSTALLS += geocoders guides maps routers
> +
> + # translations
> +-trans.extra = sh $$PWD/tools/install-translations $${APP_NAME} $$[QT_HOST_BINS]/lconvert ${INSTALL_ROOT}$$DATADIR

I believe so. I will change it.
