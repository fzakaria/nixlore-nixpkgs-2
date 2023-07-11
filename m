From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 09:30:11 +0000
Message-ID: <242026.rc1259471913@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255515397@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255515397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1259471913
X-GitHub-Login: SuperSandro2000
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

We can just rename the setting if those are upstreamed in the future, so that until then we don't need to keep the rather odd name. Also
