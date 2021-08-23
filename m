From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pympress|python-gi missing GLIBC
Date: Mon, 23 Aug 2021 04:20:49 +0000
Message-ID: <115576.c903431129@nixpkgs.nixlore.dev>
In-Reply-To: <115576@nixpkgs.nixlore.dev>
References: <115576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115576#issuecomment-903431129
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce, and this is the nixpkgs-unstable cached build:
```
$ nix-env -iA unstable.pympress
installing 'pympress-1.6.3'
...
copying path '/nix/store/xb12807ap8h0510lkp67szz2alk9bshh-pympress-1.6.3' from 'https://cache.nixos.org'...
...

$ pympress --version
Pympress: 1.6.3 ; Python: 3.9.6 ; OS: Linux 5.10.47-linuxkit #1 SMP Sat Jul 3 21:51:47 UTC 2021 ; Gtk 3.24.30 ; GLib 2.68.3 ; Poppler 21.06.1 cairo ; Cairo 1.16.0 , pycairo 1.20.1
```
https://user-images.githubusercontent.com/238528/130389531-d282d79b-4080-49ff-8047-dc261f9f6235.png

But this is nixpkgs running on lnl7/nix Docker image, not NixOS.
