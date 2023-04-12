From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Wed, 12 Apr 2023 12:51:09 +0000
Message-ID: <224806.rc1164090577@nixpkgs.nixlore.dev>
In-Reply-To: <224806.rc1164072993@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev> <224806.rc1164072993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#discussion_r1164090577
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocm-thunk/default.nix b/pkgs/development/libraries/rocm-thunk/default.nix
> @@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libdrm
>      numactl
>      valgrind
> +    gcc.cc.libgcc # TODO: unhack this?

Oh, I'm sorry.  Some people run into this unexpected strictness (evaluating even on platforms that are unsupported/broken for the package).  Hopefully it will be OK now.
