From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Fri, 29 Apr 2022 19:35:39 +0000
Message-ID: <169966.rc862092969@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862092969
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,419 @@
> [...]
> +
> +  });
> +in stdenv.mkDerivation rec {
> +  pname = "vmware-workstation";
> +  version = "16.2.3";
> +  build = "19376536";
> +
> +  buildInputs = [ libxslt libxml2 libuuid gdbm3 readline xz bzip2 cups glibc libaio vulkan-loader alsa-lib libpulseaudio libGL numactl libX11 libXi kmod ];

```suggestion
  buildInputs = [
    libxslt
    libxml2
    libuuid
    gdbm3
    readline
    xz
    bzip2
    cups
    glibc
    libaio
    vulkan-loader
    alsa-lib
    libpulseaudio
    libGL
    numactl
    libX11
    libXi
    kmod
  ];
```
