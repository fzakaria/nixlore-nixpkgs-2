From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add meta.mainProgram
Date: Tue, 04 Jan 2022 15:16:30 +0000
Message-ID: <153425.rc778161080@nixpkgs.nixlore.dev>
In-Reply-To: <153425.rc778146183@nixpkgs.nixlore.dev>
References: <153425@nixpkgs.nixlore.dev> <153425.rc778146183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153425#discussion_r778161080
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -283,6 +283,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.qemu.org/";
>      description = "A generic and open source machine emulator and virtualizer";
>      license = licenses.gpl2Plus;
> +    mainProgram = "qemu-kvm";

What is the most correct thing to be done? 

Would it make sense use `qemu-kvm` only when in linux and conditionally check that to build the string "qemu-kvm" and even other "names" for non linux? :thinking:
