From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add documentation for setting arbitrary secrets
Date: Thu, 12 Nov 2020 22:41:47 +0000
Message-ID: <103347.rc522478424@nixpkgs.nixlore.dev>
In-Reply-To: <103347.patch.6718c82d36dd@nixpkgs.nixlore.dev>
References: <103347@nixpkgs.nixlore.dev> <103347.patch.6718c82d36dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103347#discussion_r522478424
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -93,12 +93,19 @@ in {
> [...]
>            <literal>MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN</literal>,
>            <literal>MAUTRIX_TELEGRAM_APPSERVICE_HS_TOKEN</literal>,
>            <literal>MAUTRIX_TELEGRAM_TELEGRAM_API_ID</literal>,
>            <literal>MAUTRIX_TELEGRAM_TELEGRAM_API_HASH</literal> and optionally
>            <literal>MAUTRIX_TELEGRAM_TELEGRAM_BOT_TOKEN</literal>.
> +          </para>
> +
> +          <para>

Blindly relying on how the manual is assembled (i.e. that each description is inside a `<para>` *right now*) is IMHO not a good idea, this can easily cause some weird side-effects as soon as some config of our docbook build changes.
