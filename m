From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms.nix: use "32" instead of "o32" for mips32 ABI
Date: Wed, 27 Jul 2022 17:54:53 +0000
Message-ID: <170736.c1197105688@nixpkgs.nixlore.dev>
In-Reply-To: <170736@nixpkgs.nixlore.dev>
References: <170736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170736#issuecomment-1197105688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this seems like a step forward, but locally it's not a full success for me:
```
$ nix build -f pkgs/top-level/release-cross.nix bootstrapTools.mipsel-linux-gnu.bootstrapTools
error: builder for '/nix/store/nvl5dzg752jzrpnan9c0chv9rpd2i77y-bootstrap-tools.drv' failed with exit code 1;
       last 2 log lines:
       > 
       > ErrorErrorhexecuting '/nix/store/ywbgw67hrx1yj6kcg8d77nnyf987dwkw-busybox': Exec format error
```
