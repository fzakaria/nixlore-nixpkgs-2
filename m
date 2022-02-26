From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.5.2 -> 2.6.0
Date: Sat, 26 Feb 2022 20:27:10 +0000
Message-ID: <161540.rc815350778@nixpkgs.nixlore.dev>
In-Reply-To: <161540.rc814390146@nixpkgs.nixlore.dev>
References: <161540@nixpkgs.nixlore.dev> <161540.rc814390146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161540#discussion_r815350778
X-GitHub-Login: ajs124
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

no problem, and sorry for being so confrontational about it.

there seem to be a bunch (around 100) of packages using `refs/tags`, maybe we should change them all, assuming there is actually no good reason to do that.
also the documentation (doc/builders/fetchers.chapter.md) should maybe be rephrased.
