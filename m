From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:40:07 +0000
Message-ID: <185258.rc962340780@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +        $dolibarr_main_db_type='mysqli';
> +        $dolibarr_main_db_character_set='utf8';
> +        $dolibarr_main_db_collation='utf8_unicode_ci';
> +        $dolibarr_main_authentication='${app}';
> +        $dolibarr_main_prod='0';
> +        $dolibarr_main_force_https='0';
> +        $dolibarr_main_restrict_os_commands='mysqldump, mysql, pg_dump, pgrestore';
> +        $dolibarr_nocsrfcheck='0';

Why are those security features off?
