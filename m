From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.1.0 -> 11.2.0
Date: Sun, 24 Oct 2021 18:06:32 +0000
Message-ID: <142684.rc735151441@nixpkgs.nixlore.dev>
In-Reply-To: <142684.rc735141422@nixpkgs.nixlore.dev>
References: <142684@nixpkgs.nixlore.dev> <142684.rc735141422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142684#discussion_r735151441
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -78,9 +78,7 @@ let majorVersion = "11";
>        })
>  
>        # Obtain latest patch with ../update-mcfgthread-patches.sh
> -      ++ optional (!crossStageStatic && targetPlatform.isMinGW) ./Added-mcf-thread-model-support-from-mcfgthread.patch
> -
> -      ++ [ ../libsanitizer-no-cyclades.patch ];

@vcunat is correct, the patch is still in use by `gcc10` and cannot be deleted.
