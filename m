From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 17:03:21 +0000
Message-ID: <120588.rc621418872@nixpkgs.nixlore.dev>
In-Reply-To: <120588.rc621209715@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev> <120588.rc621209715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#discussion_r621418872
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -8,29 +9,30 @@
> [...]
>    ethash,
>    opencl-info,
>    ocl-icd,
>    openssl,
>    pkg-config,
>    cli11
> -}:
> +}@args:

Infinite recursion in let binding later.
