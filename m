From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 20:24:39 +0000
Message-ID: <239916.rc1242726113@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242200815@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242200815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242726113
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,434 @@
> [...]
> +          (if cfg.TLS_LISTENER != null then {
> +            TLS_LISTENER = "${cfg.address}:${builtins.toString cfg.TLS_LISTENER}";
> +            TLS_LISTENER_ONLY = cfg.TLS_LISTENER_ONLY;
> +            TLS_CERT_FILE = cfg.TLS_CERT_FILE;
> +            TLS_PRIVATE_KEY = cfg.TLS_PRIVATE_KEY;
> +            FORCE_HTTPS = cfg.FORCE_HTTPS;
> +          }
> +          else { });

changed.
