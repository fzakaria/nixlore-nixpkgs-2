From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:48:14 +0000
Message-ID: <225401.rc1168566449@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.22cb649decc0@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.22cb649decc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168566449
X-GitHub-Login: SuperSandro2000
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

```suggestion
  drush = throw "drush as a standalone package has been removed because it's no longer maintained as such and has been replaced by `drush-launcher`.";
```
we do not want to send people to that PR
