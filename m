From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: add support for 4MB flash image
Date: Thu, 27 Jul 2023 21:46:48 +0000
Message-ID: <244346.rc1276851217@nixpkgs.nixlore.dev>
In-Reply-To: <244346.rc1276578424@nixpkgs.nixlore.dev>
References: <244346@nixpkgs.nixlore.dev> <244346.rc1276578424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244346#discussion_r1276851217
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -1,5 +1,7 @@
>  { stdenv, nixosTests, lib, edk2, util-linux, nasm, acpica-tools, llvmPackages
>  , csmSupport ? false, seabios ? null
> +, fdSize2MB ? csmSupport

I didn't dig into why it was already this way, but yeah this keeps the existing output the same for CSM.
