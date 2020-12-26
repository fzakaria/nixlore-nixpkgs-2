From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sat, 26 Dec 2020 20:48:40 +0000
Message-ID: <107654.rc549030121@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549025962@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549025962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549030121
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-registration/default.nix b/pkgs/servers/matrix-registration/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +with python3Packages;
> +let
> +  # officially supported database drivers
> +  dbDrivers = [
> +    psycopg2
> +    # sqlite driver is already shipped with python by default
> +  ];

oh shouldn't have applied this, since buildPythonPackage is also part of python3packages
