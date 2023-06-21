From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:13:20 +0000
Message-ID: <238777.rc1237260192@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235516955@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235516955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237260192
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/esdm/default.nix b/pkgs/applications/misc/esdm/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, es_cpu ? true
> +, es_kernel ? true
> +, es_irq ? true
> +, es_sched ? true
> +, es_hwrand ? true
> +, hash_sha512 ? false
> +, hash_sha3_512 ? true
> +, debugMode ? false

Removed the option in commit: bd548c32d18800abec14d4c49823091509b2e1e6
