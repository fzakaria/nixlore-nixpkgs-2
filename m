From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.5.2 -> 2.6.0
Date: Sat, 26 Feb 2022 23:52:49 +0000
Message-ID: <161540.rc815367828@nixpkgs.nixlore.dev>
In-Reply-To: <161540.rc814390146@nixpkgs.nixlore.dev>
References: <161540@nixpkgs.nixlore.dev> <161540.rc814390146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161540#discussion_r815367828
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -8,17 +8,17 @@
> [...]
> -    owner  = "timescale";
> -    repo   = "timescaledb";
> +    owner = "timescale";
> +    repo = "timescaledb";
>      # some branches are named like tags which confuses git
> -    rev    = "refs/tags/${version}";
> -    sha256 = "sha256-eq2dljS8+0fRcA7hQr5yOV1FXtMyaajjYFqpw+DYt1A=";
> +    rev = "refs/tags/${version}";

@ajs124 sorry for not responding in the first place! I was waiting on further comments :) ...I'll change it in the next update (if it doesn't get updated in the meantime with the other pkgs).
