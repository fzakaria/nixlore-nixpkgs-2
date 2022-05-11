From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 11 May 2022 17:22:40 +0000
Message-ID: <171220.rc870569518@nixpkgs.nixlore.dev>
In-Reply-To: <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r870569518
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -374,6 +381,222 @@ in {
> [...]
> +      defaultLocale = mkOption {
> +        default = null;
> +        type = types.nullOr types.str;
> +        example = "de_CH";
> +        description = ''
> +          <warning>
> +           <para>This option exists since Nextcloud 21! If older versions are used,
> +            this will throw an eval-error!</para>

```suggestion
           <para>This option has only existed since Nextcloud 21! If an older version
            of Nextcloud is used, this will throw an error.</para>
```
