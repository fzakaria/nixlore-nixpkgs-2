From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 12:49:32 +0000
Message-ID: <107654.rc549109591@nixpkgs.nixlore.dev>
In-Reply-To: <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549109591
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +            type = types.str;
> +            description =
> +              "The registration shared secret with the synapse configuration";
> +            example = "RegistrationSharedSecret";
> +            default = optionalString config.services.matrix-synapse.enable
> +              config.services.matrix-synapse.registration_shared_secret;
> +          };
> +          admin_secret = mkOption {

See comments for `registration_shared_secret` - same applies here.
