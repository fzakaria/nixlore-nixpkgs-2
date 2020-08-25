From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Octoprint: 1.4.0 -> 1.4.2
Date: Tue, 25 Aug 2020 19:02:38 +0000
Message-ID: <96294.rc476672621@nixpkgs.nixlore.dev>
In-Reply-To: <96294.rc476651920@nixpkgs.nixlore.dev>
References: <96294@nixpkgs.nixlore.dev> <96294.rc476651920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96294#discussion_r476672621
X-GitHub-Login: j0hax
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

> Please keep the dependencies split over multiple lines. Otherwise the line becomes too long. It would also be OK to have one dependency per line.

I hope using [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt) is acceptable.
