From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 21:27:21 +0000
Message-ID: <242026.rc1260300726@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1260252396@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1260252396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260300726
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,180 @@
> [...]
> +      type = types.attrsOf workerInstanceType;
> +      default = { };
> +      example = {
> +        "federation_sender1" = {
> +          settings = {
> +            worker_name = "federation_sender1";
> +            worker_app = "synapse.app.generic_worker";
> +

We do actually, so we can just remove it. I'll show off a more advanced worker rather than the super simple federation_sender
