From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Mon, 08 May 2023 10:37:17 +0000
Message-ID: <230120.rc1187293436@nixpkgs.nixlore.dev>
In-Reply-To: <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev> <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#discussion_r1187293436
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -261,11 +267,13 @@ in {
> [...]
> -            available options.
> +            Arguments for the specified certificate loader.
> +
> +            In case the `tls` loader is set, the defaults are considered secure
> +            and there is no need to change anything in most cases.
> +            For available options see [upstream manual](https://maddy.email/reference/tls/).
> +
> +            For ACME configuration, see [https://maddy.email/reference/tls-acme](following page).

```suggestion
            For ACME configuration, see [the following page](https://maddy.email/reference/tls-acme).
```
