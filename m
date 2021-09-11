From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flask-restx: 0.4.0 -> 0.5.1
Date: Sat, 11 Sep 2021 13:08:19 +0000
Message-ID: <137372.rc706611263@nixpkgs.nixlore.dev>
In-Reply-To: <137372.patch.9e1267fad1ea@nixpkgs.nixlore.dev>
References: <137372@nixpkgs.nixlore.dev> <137372.patch.9e1267fad1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137372#discussion_r706611263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
> @@ -20,27 +20,34 @@
> [...]
> -    # https://github.com/python-restx/flask-restx/pull/341
> -    substituteInPlace requirements/install.pip \
> -      --replace "Flask>=0.8, <2.0.0" "Flask>=0.8, !=2.0.0" \
> -      --replace "werkzeug <2.0.0" "werkzeug !=2.0.0"
> -  '';
> -
> -  propagatedBuildInputs = [ aniso8601 jsonschema flask werkzeug pytz six ]
> -    ++ lib.optionals isPy27 [ enum34 ];

Please remove enum34 from inputs.
