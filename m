From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 19:25:28 +0000
Message-ID: <130824.rc673414723@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r673414723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      at a time and ventoy will give you a boot menu to select them
> +      (screenshot).  x86 Legacy BIOS, IA32 UEFI, x86_64 UEFI, ARM64 UEFI and
> +      MIPS64EL UEFI are supported in the same way.  Most type of OS supported
> +      (Windows/WinPE/Linux/Unix/VMware/Xen...).
> +    '';
> +    homepage = "https://www.ventoy.net";
> +    license = licenses.gpl3;
> +    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "mipsel-linux" ];

```suggestion
    platforms = platforms.linux;
```
