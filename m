From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Wed, 17 Aug 2022 03:29:20 +0000
Message-ID: <161805.rc947418470@nixpkgs.nixlore.dev>
In-Reply-To: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r947418470
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -0,0 +1,777 @@
> [...]
> +
> +          CDN_URL = cfg.cdnUrl;
> +          FORCE_HTTPS = builtins.toString cfg.forceHttps;
> +          ENABLE_UPDATES = builtins.toString cfg.enableUpdateCheck;
> +          WEB_CONCURRENCY = builtins.toString cfg.concurrency;
> +          MAXIMUM_IMPORT_SIZE = builtins.toString cfg.maximumImportSize;
> +          DEBUG = cfg.debugOutput;
> +          GOOGLE_ANALYTICS_ID = lib.lib.optionalString (cfg.googleAnalyticsId != null) cfg.googleAnalyticsId;

`lib.lib` → `lib`, as well as two other occurences
