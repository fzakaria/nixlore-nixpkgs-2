From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Fri, 30 Jun 2023 11:44:49 +0000
Message-ID: <238777.rc1247772624@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1246404291@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1246404291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1247772624
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, es_jitterRng ? true # enable support for the entropy source: jitter rng
> +, es_cpu ? true # enable support for the entropy source: cpu-based entropy
> +, es_kernel ? true # enable support for the entropy source: kernel-based entropy
> +, es_irq ? true # enable support for the entropy source: interrupt-based entropy
> +, es_sched ? true # enable support for the entropy source: scheduler-based entropy
> +, es_hwrand ? true # enable support for the entropy source: /dev/hwrng
> +, hash_sha512 ? false # set the conditioning hash: SHA2-512
> +, hash_sha3_512 ? true # set the conditioning hash: SHA3-512

I'd say let's go for camelCase then. "highly recommended" is good enough :D. Maybe we can nudge the documentation team that this convention should be integrated into the manual too (I couldn't find anything about this in there).
