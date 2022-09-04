From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:39:26 +0000
Message-ID: <185258.rc962340689@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +        $dolibarr_main_document_root='${webroot}';
> +        $dolibarr_main_url_root_alt='/custom';
> +        $dolibarr_main_document_root_alt='${webroot}/custom';
> +        $dolibarr_main_data_root='/var/lib/${app}/documents';
> +        $dolibarr_main_db_host='localhost';
> +        $dolibarr_main_db_port='3306';
> +        $dolibarr_main_db_name='${app}';
> +        $dolibarr_main_db_prefix='llx_';

The host, port and prefix should be configurable.
