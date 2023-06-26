From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 20:21:47 +0000
Message-ID: <239916.rc1242723574@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242195470@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242195470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242723574
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,434 @@
> [...]
> +
> +      address = mkOption {
> +        description = "address to listen on";
> +        default = "127.0.0.1";
> +        type = types.string;
> +      };
> +
> +      LISTENER = mkOption {

That is true, but I sticked to the upstream namings to make it easy to look up the docs. Unless you have a strong opinion against it, I'd just stick with the name to be consistent with upstream docs
