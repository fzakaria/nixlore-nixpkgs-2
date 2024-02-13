From: "joshpearce" <joshpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-vault: missing xdg-open
Date: Tue, 13 Feb 2024 16:58:48 +0000
Message-ID: <121154.c1942008998@nixpkgs.nixlore.dev>
In-Reply-To: <121154@nixpkgs.nixlore.dev>
References: <121154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121154#issuecomment-1942008998
X-GitHub-Login: joshpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this have broke darwin support. I just tried switching to unstable and got this error:

`       error: Package ‘xdg-user-dirs-0.18’ in /nix/store/8zgn73r04imfsn9sjynvp0nkkwppxngf-source/pkgs/tools/X11/xdg-user-dirs/default.nix:22 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]`
