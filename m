From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update python3Packages.{markupsafe,jinja2,itsdangerous,werkzeug,flask,click}
Date: Wed, 02 Jun 2021 19:48:19 +0000
Message-ID: <125414.rc644272898@nixpkgs.nixlore.dev>
In-Reply-To: <125414.rc644267166@nixpkgs.nixlore.dev>
References: <125414@nixpkgs.nixlore.dev> <125414.rc644267166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125414#discussion_r644272898
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
> @@ -1,30 +1,56 @@
> [...]
> +  ] ++ lib.optionals (pythonOlder "3.7") [
> +    dataclasses
> +  ];
> +
> +  checkInputs = [
> +    pytest-timeout
> +    pytest-xprocess
> +    pytestCheckHook

Alphabetically sorted
