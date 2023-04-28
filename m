From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Fri, 28 Apr 2023 16:13:34 +0000
Message-ID: <228355.c1527789087@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1527789087
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two logs for you. Captured with `QEMU_KERNEL_PARAMS='loglevel=10  systemd.log_level=debug systemd.log_target=console boot.trace' USE_TMPDIR=0 TMPDIR=$PWD result/bin/run-nose-vm  &> trace-working.log` and terminating after a manual count of ten with `ctrl-a x`.

* [trace-broken.log](https://github.com/NixOS/nixpkgs/files/11355393/trace.log)
* [trace-working.log](https://github.com/NixOS/nixpkgs/files/11355394/trace-working.log)
