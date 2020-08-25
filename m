From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Octoprint: 1.4.0 -> 1.4.2
Date: Tue, 25 Aug 2020 19:19:03 +0000
Message-ID: <96294.rc476681453@nixpkgs.nixlore.dev>
In-Reply-To: <96294.rc476651920@nixpkgs.nixlore.dev>
References: <96294@nixpkgs.nixlore.dev> <96294.rc476651920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96294#discussion_r476681453
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -16,58 +16,60 @@ let
> [...]
>            propagatedBuildInputs = with super; [
> -            awesome-slugify flask flask_assets rsa requests pkginfo watchdog
> -            semantic-version werkzeug flaskbabel tornado
> -            psutil pyserial flask_login netaddr markdown
> -            pylru pyyaml sarge feedparser netifaces click websocket_client
> -            scandir chainmap future wrapt monotonic emoji jinja2
> -            frozendict cachelib sentry-sdk filetype markupsafe
> +            octoprint-firmwarecheck octoprint-filecheck markupsafe tornado markdown rsa regex flask jinja2 flask_login flask-babel flask_assets werkzeug itsdangerous cachelib pyyaml pyserial netaddr watchdog sarge netifaces pylru pkginfo requests semantic-version psutil click feedparser future websocket_client wrapt emoji frozendict sentry-sdk filetype unidecode blinker

Yes, of course.  Apparently nixpkgs-fmt 1.0.0 seems to format the file differently, but I'm happy with the current version.
