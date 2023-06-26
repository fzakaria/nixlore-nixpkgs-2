From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 20:25:35 +0000
Message-ID: <239916.rc1242726914@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242211923@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242211923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242726914
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,422 @@
> [...]
> +
> +      LISTENER = mkOption {
> +        description = "port to use for http";
> +        default = 6080;
> +        type = types.nullOr types.int;
> +      };
> +
> +      PROFILE_LISTENER = mkOption {

The settings is called like this upstream. I'd vouch for keeping it as is so the docs are consistent.
