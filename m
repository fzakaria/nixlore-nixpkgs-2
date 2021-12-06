From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBDSQLite: 1.66 -> 1.70
Date: Mon, 06 Dec 2021 07:31:40 +0000
Message-ID: <148574.rc762757403@nixpkgs.nixlore.dev>
In-Reply-To: <148574.rc762494938@nixpkgs.nixlore.dev>
References: <148574@nixpkgs.nixlore.dev> <148574.rc762494938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148574#discussion_r762757403
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6091,6 +6091,13 @@ let
>      patches = [
>        # Support building against our own sqlite.
>        ../development/perl-modules/DBD-SQLite/external-sqlite.patch
> +
> +      # Pull upstream fix for test failures against sqlite-3.37.
> +      (fetchpatch {

The perl updates pull from cpan, not github
