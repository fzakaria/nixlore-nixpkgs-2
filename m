From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 16:07:24 +0000
Message-ID: <225401.rc1168966795@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1168566449@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1168566449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168966795
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -395,6 +395,10 @@ mapAliases ({
>    double_conversion = throw "'double_conversion' has been renamed to/replaced by 'double-conversion'"; # Converted to throw 2022-02-22
>    draftsight = throw "draftsight has been removed, no longer available as freeware"; # Added 2020-08-14
>    dragon-drop = throw "'dragon-drop' has been removed in favor of 'xdragon'"; # Added 2022-04-10;
> +  drush = throw (
> +    "drush has been removed because it's not maintained anymore as a standalone tool. " +
> +    "Use `drush-launcher` instead. Also see https://github.com/drush-ops/drush/pull/5537"
> +  );

Done.
