From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 19:54:07 +0000
Message-ID: <205636.rc1057884808@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057884808
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,163 @@
> [...]
> +in {
> +  options = {
> +    services.webhook = {
> +      enable = mkEnableOption (mdDoc ''
> +        [Webhook]. It's a server written in Go that allows you to create HTTP endpoints (hooks),
> +        which execute configured commands for any person or service that knows the URL.
> +
> +        [Webhook]: https://github.com/adnanh/webhook

```suggestion
        [Webhook](https://github.com/adnanh/webhook). It's a server written in Go that allows you to create HTTP endpoints (hooks),
        which execute configured commands for any person or service that knows the URL
```

Otherwise the appended `.` looks really awkward 😬
