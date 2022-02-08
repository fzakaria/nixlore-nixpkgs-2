From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Tue, 08 Feb 2022 23:16:40 +0000
Message-ID: <158605.rc802139131@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc801744384@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc801744384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r802139131
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +159,500 @@ in {
> [...]
> +                    type = types.port;
> +                    example = 8448;
> +                    description = ''
> +                      The port to listen for HTTP(S) requests on.
> +                    '';
> +                  };
> +
> +                  bind_addresses = mkOption {

I would be fine with removing it again.
