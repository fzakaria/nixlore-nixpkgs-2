From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 2.9.1 -> 2.9.2
Date: Wed, 25 Jan 2023 14:32:55 +0000
Message-ID: <212467.rc1086715894@nixpkgs.nixlore.dev>
In-Reply-To: <212467.rc1085815909@nixpkgs.nixlore.dev>
References: <212467@nixpkgs.nixlore.dev> <212467.rc1085815909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212467#discussion_r1086715894
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -8,7 +8,7 @@

Ah excellent, sorry for the oversight-- works well now. Another formatting nit though; `postgresql_package` should _realllly_ be `postgresqlPackage`, or maybe even `postgresPackage`. 

NixOS (and most of Nixpkgs) tend to be camelCase everywhere unless it's something where we're explicitly translating into another format, like [RFC42](https://github.com/NixOS/rfcs/pull/42) `settings`. (Though, it seems the Postgres test is full of violations)
