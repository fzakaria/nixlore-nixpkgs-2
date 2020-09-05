From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: Stop using versioned config dirs
Date: Sat, 05 Sep 2020 16:08:12 +0000
Message-ID: <95358.c687630203@nixpkgs.nixlore.dev>
In-Reply-To: <95358@nixpkgs.nixlore.dev>
References: <95358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95358#issuecomment-687630203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to try some tests on latest `staging-next`
```sh
nix build -f nixos/release-combined.nix nixos.tests.installer.swraid.x86_64-linux
```
but got blocked by
```
builder for '/nix/store/HASH1-fontconfig-conf.drv' failed with exit code 1; last 1 log lines:
  ln: failed to create symbolic link '/nix/store/HASH2-fontconfig-conf/etc/fonts/conf.d/50-user.conf': File exists
```

_You'll probably know way faster than me._
