From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Tue, 09 May 2023 20:01:40 +0000
Message-ID: <230888.rc1189077725@nixpkgs.nixlore.dev>
In-Reply-To: <230888.rc1189017928@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev> <230888.rc1189017928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#discussion_r1189077725
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
> @@ -17,11 +17,11 @@ and optionally supports
> [...]
> -default, a local database will be created and nextcloud will connect to it via
> -socket; this can be disabled by setting
> +either `sqlite` (the default), `mysql`, or `pgsql`. For the last two a local
> +database may be created by setting
>  [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally)
> -to `false`.
> +to `true`, this will also configure nextcloud connect to it through unix
> +socket.

I meant to say something in the lines of "you may use this option to create a database", I'll rewrite it to be clearer, thanks.
