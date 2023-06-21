From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:17:44 +0000
Message-ID: <238777.rc1237267197@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237007704@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237007704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237267197
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, es_jitterRng ? true
> +, es_cpu ? true
> +, es_kernel ? true
> +, es_irq ? true
> +, es_sched ? true
> +, es_hwrand ? true
> +, hash_sha512 ? false
> +, hash_sha3_512 ? true

Im going to add comments to these, to explain them a bit. The comments are added with commit: (https://github.com/NixOS/nixpkgs/pull/238777/commits/8be5b2fe775d868b1c853f97d5f2e744cd219380)
