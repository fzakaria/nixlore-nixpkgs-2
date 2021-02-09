From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Tue, 09 Feb 2021 07:36:01 +0000
Message-ID: <90152.c775736035@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-775736035
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000  hope this helps I am using gdm and xorg.
```
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (==) NVIDIA(G0): Depth 24, (==) framebuffer bpp 32
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (==) NVIDIA(G0): RGB weight 888
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (==) NVIDIA(G0): Default visual is TrueColor
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (==) NVIDIA(G0): Using gamma correction (1.0, 1.0, 1.0)
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (**) Option "AllowNVIDIAGpuScreens"
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (**) NVIDIA(G0): Enabling 2D acceleration
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) Loading sub module "glxserver_nvidia"
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) LoadModule: "glxserver_nvidia"
Feb 09 12:17:34 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) Loading /nix/store/ndr07rsks502qsrzybl2q26lisl30hsp-nvidia-x11-460.39-5.10.14-bin/lib/xorg/modules/extensions/libglxserver_nvidia.so
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) Module glxserver_nvidia: vendor="NVIDIA Corporation"
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]:         compiled for 1.6.99.901, module version = 1.0.0
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]:         Module class: X.Org Server Extension
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) NVIDIA GLX Module  460.39  Thu Jan 21 21:51:40 UTC 2021
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) NVIDIA: The X server supports PRIME Render Offload.
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (EE) NVIDIA(GPU-0): Failed to initialize the NVIDIA GPU at PCI:1:0:0.  Please
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (EE) NVIDIA(GPU-0):     check your system's kernel log for additional error
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (EE) NVIDIA(GPU-0):     messages and refer to Chapter 8: Common Problems in the
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (EE) NVIDIA(GPU-0):     README for additional information.
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (EE) NVIDIA(GPU-0): Failed to initialize the NVIDIA graphics device!
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (EE) NVIDIA(G0): Failing initialization of X screen
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) UnloadModule: "nvidia"
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) UnloadSubModule: "glxserver_nvidia"
Feb 09 12:17:35 X542URR /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1821]: (II) Unloading glxserver_nvidia
```
This the error `journalctl -xb` shows me. The output for lspci is
```
01:00.0 3D controller: NVIDIA Corporation GM108M [GeForce 930MX] (rev a2)
00:02.0 VGA compatible controller: Intel Corporation UHD Graphics 620 (rev 07)
```
