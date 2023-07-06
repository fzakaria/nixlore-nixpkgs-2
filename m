From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Thu, 06 Jul 2023 23:19:57 +0000
Message-ID: <221318.rc1255016105@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1253521249@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1253521249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1255016105
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -30,6 +30,8 @@
>  
>  - `mariadb` now defaults to `mariadb_1011` instead of `mariadb_106`, meaning the default version was upgraded from 10.6.x to 10.11.x. See the [upgrade notes](https://mariadb.com/kb/en/upgrading-from-mariadb-10-6-to-mariadb-10-11/) for potential issues.
>  
> +-  The `matrix-synapse` package does not accept the `enableSystemd` and `enableRedis` arguments anymore. All extras can now instead be configured from services.matrix-synapse.extras. Most of them will automatically be discovered and installed, when the relevant configuration sections are present.

Expanded, I hope the sentence structure still makes sense now,
