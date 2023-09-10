From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 10:30:19 +0000
Message-ID: <241973.rc1320742048@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320742048
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -727,13 +784,124 @@ in {
> [...]
> +          };
> +        };
> +      };
> +
> +      workers = lib.mkOption {
> +        default = { };
> +        description = lib.mdDoc ''
> +          Options for configuring workers. See `services.matrix-synapse.workers.enable`

I'd prefer to have `[](#opt-services.matrix-synapse.workers.enable)` here (same for other references to options). I know it's a little bit of search-and-replace work now, but the upside is that you can click on a link to the option in the HTML manual and get directly to the documentation of the option you reference here.
