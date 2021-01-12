From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Tue, 12 Jan 2021 11:34:02 +0000
Message-ID: <109035.rc555704964@nixpkgs.nixlore.dev>
In-Reply-To: <109035.patch.6cf2b5466dd9@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.patch.6cf2b5466dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555704964
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -182,6 +182,17 @@
> [...]
> + <section xml:id="installing-apps-php-extensions-nextcloud">
> +  <title>Installing Apps and PHP extensions</title>
> +
> +  <para>
> +   Nextcloud apps are installed statefully through the web interface.
> +
> +   Some apps may require extra PHP extensions to be installed.
> +   This can be configured with the <link linkend="opt-services.nextcloud.phpExtraExtensions">nextcloud.phpExtraExtensions</link> setting.

`<xref linkend="opt-..." />`.
