From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Tue, 09 Aug 2022 08:09:22 +0000
Message-ID: <181478.rc941033883@nixpkgs.nixlore.dev>
In-Reply-To: <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r941033883
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -180,6 +180,35 @@ with lib;
> [...]
> +    };
> +
> +    recommendedTlsSettings = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = "
> +        Enable recommended TLS settings.
> +      ";

```suggestion
      description = "Enable recommended TLS settings.";
```
Should probably not be a multi-line string.
