From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Wed, 12 Apr 2023 15:49:08 +0000
Message-ID: <224806.rc1164328104@nixpkgs.nixlore.dev>
In-Reply-To: <224806.rc1164072993@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev> <224806.rc1164072993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#discussion_r1164328104
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocm-thunk/default.nix b/pkgs/development/libraries/rocm-thunk/default.nix
> @@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libdrm
>      numactl
>      valgrind
> +    gcc.cc.libgcc # TODO: unhack this?

Please try https://github.com/NixOS/nixpkgs/pull/225846 it is the proper fix for this.
