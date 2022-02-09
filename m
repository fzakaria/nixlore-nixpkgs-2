From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Wed, 09 Feb 2022 00:09:39 +0000
Message-ID: <158605.rc802163422@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc801744384@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc801744384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r802163422
X-GitHub-Login: mweinelt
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

I already made some changes, PTAL.

[`e9c74b5` (#158605)](https://github.com/NixOS/nixpkgs/pull/158605/commits/e9c74b57e5e55b34aa55f562bc86d9ebfe2f59f5)
