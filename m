From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:17:17 +0000
Message-ID: <251687.rc1431391963@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1431391963
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +            type = types.str;
> +            example = "https://cryptpad.example.com";
> +            default = "";
> +            description = mdDoc "This is the URL that users will enter to load your instance";
> +          };
> +          httpSafeOrigin = mkOption {
> +            type = types.nullOr types.str;
> +            example = "https://cryptpad-ui.example.com. Apparently optional but recommended.";

huh that Apparently optional message was wrong in my commit, but probably belongs to description more than the example...
