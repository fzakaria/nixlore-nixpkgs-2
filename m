From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 05 Jul 2023 19:10:08 +0000
Message-ID: <221318.rc1253521249@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.9f6ed8c2b26a@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.9f6ed8c2b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1253521249
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -30,6 +30,8 @@
>  
>  - `mariadb` now defaults to `mariadb_1011` instead of `mariadb_106`, meaning the default version was upgraded from 10.6.x to 10.11.x. See the [upgrade notes](https://mariadb.com/kb/en/upgrading-from-mariadb-10-6-to-mariadb-10-11/) for potential issues.
>  
> +-  The `matrix-synapse` package does not accept the `enableSystemd` and `enableRedis` arguments anymore. All extras can now instead be configured from services.matrix-synapse.extras. Most of them will automatically be discovered and installed, when the relevant configuration sections are present.

It would be nice to linkify `services.matrix-synapse.extras`. Also, it's probably reasonable to explain a few more implications for those who don't use the module at all (i.e. that `extras` is supposed to be used and that `matrix-synapse` vs `matrix-synapse-unwrapped` are different things).
