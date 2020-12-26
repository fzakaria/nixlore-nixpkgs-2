From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sat, 26 Dec 2020 20:38:34 +0000
Message-ID: <107654.rc549029324@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549028817@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549028817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549029324
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-registration/default.nix b/pkgs/servers/matrix-registration/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    flask
> +    flask-babel
> +    flask-cors
> +    flask-httpauth
> +    flask-limiter
> +    flask_sqlalchemy
> +    python-dateutil
> +    pytest

Oh, and if you're using pytest to run tests, please look into pytestCheckHook, as it results in a cleaner testing definition.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook
