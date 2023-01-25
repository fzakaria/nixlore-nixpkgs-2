From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 2.9.1 -> 2.9.2
Date: Wed, 25 Jan 2023 07:02:32 +0000
Message-ID: <212467.rc1086264254@nixpkgs.nixlore.dev>
In-Reply-To: <212467.rc1085815909@nixpkgs.nixlore.dev>
References: <212467@nixpkgs.nixlore.dev> <212467.rc1085815909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212467#discussion_r1086264254
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -8,7 +8,7 @@

The toplevel `timescaledb` attribute is meant to be used with the toplevel `postgresql` attribute, which is at the time of this pr `postgresql_14`.
