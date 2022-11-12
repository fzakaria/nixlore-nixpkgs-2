From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hedgedoc: update features note with hedgedoc
Date: Sat, 12 Nov 2022 22:51:26 +0000
Message-ID: <199053.rc1020815451@nixpkgs.nixlore.dev>
In-Reply-To: <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev> <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053#discussion_r1020815451
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -351,7 +355,7 @@ in
>        uploadsPath = mkOption {
>          type = types.str;
>          default = "${cfg.workDir}/uploads";
> -        defaultText = literalExpression "/var/lib/${name}/uploads";
> +        defaultText = literalExpression "\"/var/lib/${name}/uploads\"";

```suggestion
        defaultText = literalExpression "\"\${cfg.workDir}/uploads\"";
```
