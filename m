From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 24 Sep 2021 23:43:04 +0000
Message-ID: <139174.rc715953837@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r715953837
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +        };
> +        # TODO: this is a secret, should not be in nix-store
> +        options.jwt_secret = mkOption {
> +          type = types.str;
> +          description = "json web token for authorization between server and client";
> +        };
> +        options.federation = {
> +          enabled = mkEnableOption "whether to enable activitypub federation.";

```suggestion
          enabled = mkEnableOption "activitypub federation";
```
