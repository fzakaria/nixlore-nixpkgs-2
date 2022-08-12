From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Fri, 12 Aug 2022 16:16:54 +0000
Message-ID: <185258.rc944619847@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r944619847
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +        $dolibarr_nocsrfcheck='0';
> +        $dolibarr_main_instance_unique_id='${uniqueIdPlaceholder}';
> +        $dolibarr_mailing_limit_sendbyweb='0';
> +        $dolibarr_main_distrib='standard';
> +      '';
> +    in stringAfter [ "etc" "groups" "users" ] ''
> +      # Setup folders in /var/lib/${app}/documents
> +      mkdir -p /var/lib/${app}/documents/{mycompany,medias,users,facture,propale,ficheinter,produit,doctemplates}

I see some french folder names here. Is it expected or is this some company specific remnants?
