From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Mon, 07 Jun 2021 22:35:18 +0000
Message-ID: <125896.rc646985201@nixpkgs.nixlore.dev>
In-Reply-To: <125896.rc646977313@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.rc646977313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r646985201
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> -    owner  = "zdevito";
> -    repo   = "terra";
> -    rev    = "ef6a75ffee15a30f3c74f4e6943851cfbc0fec3d";
> -    sha256 = "0aky17vbv3d9zng34hp17p9zb00dbzwhvzsdjzrrqvk9lmyvix0s";
> +    owner = "terralang";
> +    repo = "terra";
> +    rev = "release-${version}";
> +    sha256 = "15ik32xnwyf3g57jvvaz24f6a18lv3a86341rzjbs30kd5045qzd";

We discussed this in [#122665](https://github.com/NixOS/nixpkgs/pull/122665/files#r637333422). If you start off https://github.com/terralang/terra/commit/8f3b656ff5345717fffcbd476c431167e1a6fe7c you won't need `get-compiler-from-envvar-fix-cpu-detection.patch`; cleaner PR!
