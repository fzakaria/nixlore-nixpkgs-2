From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 19 Dec 2022 14:09:10 +0000
Message-ID: <205636.rc1052238294@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1052238294
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +      urlPrefix = mkOption {
> +        type = types.str;
> +        default = "hooks";
> +        description = mdDoc ''
> +          The URL path prefix to use for served hooks
> +
> +          Example: protocol://yourserver:port/PREFIX/:hook-id
> +        '';

```suggestion
        example = "protocol://yourserver:port/PREFIX/:hook-id";
        description = mdDoc ''
          The URL path prefix to use for served hooks.
        '';
```
