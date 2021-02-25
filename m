From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.0.2 -> 2.1.0
Date: Thu, 25 Feb 2021 09:57:00 +0000
Message-ID: <114304.rc582696456@nixpkgs.nixlore.dev>
In-Reply-To: <114304.patch.6a26626f7f69@nixpkgs.nixlore.dev>
References: <114304@nixpkgs.nixlore.dev> <114304.patch.6a26626f7f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114304#discussion_r582696456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      owner  = "timescale";
>      repo   = "timescaledb";
>      rev    = "refs/tags/${version}";

refs/tags/ can be removed.
