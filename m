From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Wed, 19 May 2021 18:25:30 +0000
Message-ID: <120010.rc635485021@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc634001799@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc634001799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r635485021
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,479 @@
> [...]
> +            #cipher_list = "ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-SHA384:ECDHE-RSA-AES256-SHA384:ECDHE-ECDSA-AES128-SHA256:ECDHE-RSA-AES128-SHA256";
> +
> +            # Option specific to rustls based HTTPS listeners
> +            rustls_cipher_list = [ "TLS13_CHACHA20_POLY1305_SHA256" ];
> +          }
> +        ];
> +
> +        applications = {

I'll probably need help with this, as I don't know how to go about integrating `security.acme`.
