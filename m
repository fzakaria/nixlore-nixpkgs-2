From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:19:23 +0000
Message-ID: <242026.rc1255524504@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255515397@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255515397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255524504
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/synapse.md b/nixos/modules/services/matrix/synapse/synapse.md
> @@ -113,6 +113,31 @@ in {
>  }
>  ```
>  
> +### Workers {#module-services-matrix-synapse-workers}
> +
> +The synapse module also supports instantiating workers via the `services.matrix-synapse.workers.instances` option.

Again, I picked workers.instances so that it's open for workers.federationSenders = 2; and the like in the future.

This was supposed to only be part 1 of the upstreaming effort
