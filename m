From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 06 Oct 2022 00:40:46 +0000
Message-ID: <191922.rc988458259@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r988458259
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +        description = mdDoc ''
> +          Path to a TLS key, required when `tls.cert` is set.
> +        '';
> +        example = "/etc/karma/certs/tls_key.key";
> +      };
> +    };
> +
> +    config = mkOption {

By convention we call this option `settings` in NixOS.
