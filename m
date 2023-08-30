From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Wed, 30 Aug 2023 09:48:33 +0000
Message-ID: <243288.rc1310003128@nixpkgs.nixlore.dev>
In-Reply-To: <243288.rc1271563731@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.rc1271563731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1310003128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -88,6 +88,8 @@
>  
>  - The `go-ethereum` package has been updated to v1.12.0. This drops support for proof-of-work. Its GraphQL API now encodes all numeric values as hex strings and the GraphQL UI is updated to version 2.0. The default database has changed from `leveldb` to `pebble` but `leveldb` can be forced with the --db.engine=leveldb flag. The `checkpoint-admin` command was [removed along with trusted checkpoints](https://github.com/ethereum/go-ethereum/pull/27147).
>  
> +- `libpulsar` Python wrapper support has been removed and is now a standalone Python package `pythonPackages.pulsar`. See new standalone [repository](https://github.com/apache/pulsar-client-python) for more details.

please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix
