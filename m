From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add meta.mainProgram
Date: Tue, 04 Jan 2022 15:09:39 +0000
Message-ID: <153425.rc778155478@nixpkgs.nixlore.dev>
In-Reply-To: <153425.rc778146183@nixpkgs.nixlore.dev>
References: <153425@nixpkgs.nixlore.dev> <153425.rc778146183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153425#discussion_r778155478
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

> Isn't `qemu-kvm` only available on Linux? Not sure if this is the best default binary.

Have no idea.

I see this:

https://github.com/NixOS/nixpkgs/blob/57e660a35eccd602e8d1811df7b8eb0701b8585d/pkgs/applications/virtualization/qemu/default.nix#L244-L253
