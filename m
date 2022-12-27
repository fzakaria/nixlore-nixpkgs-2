From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 19:57:09 +0000
Message-ID: <205636.rc1057886002@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057886002
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,163 @@
> [...]
> +        type = types.str;
> +        default = "";
> +        example = "-nopanic";
> +        description = mdDoc ''
> +          These are arguments passed to the webhook command in the systemd service.
> +          You can find the available arguments and options on [Github][parameters]
> +
> +          [parameters]: https://github.com/adnanh/webhook/blob/master/docs/Webhook-P1arameters.md

```suggestion
          [parameters]: https://github.com/adnanh/webhook/blob/master/docs/Webhook-Parameters.md
```
