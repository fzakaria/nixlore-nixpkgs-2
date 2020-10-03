From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pure-python-adb,adb-shell,androidtv}: init
Date: Sat, 03 Oct 2020 14:47:15 +0000
Message-ID: <98452.rc499154030@nixpkgs.nixlore.dev>
In-Reply-To: <98452.patch.2fd78292fe69@nixpkgs.nixlore.dev>
References: <98452@nixpkgs.nixlore.dev> <98452.patch.2fd78292fe69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98452#discussion_r499154030
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-python-adb/default.nix b/pkgs/development/python-modules/pure-python-adb/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0kdr7w2fhgjpcf1k3l6an9im583iqkr6v8hb4q1zw30nh3bqkk0f";
> +  };
> +
> +  # Disable tests as they require docker, docker-compose and a dedicated
> +  # android emulator
> +  doCheck = false;
> +

Whoops, we're missing a `pythonImportsCheck` here.

Last gotcha.
