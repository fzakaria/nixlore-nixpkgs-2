From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sun, 16 Oct 2022 17:18:09 +0000
Message-ID: <191665.c1280013179@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#issuecomment-1280013179
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but I was not able to `nix-build systemd-boot.nix -A update` on master, @roberth do you have an idea if there were changes in how NixOS tests are supposed to be run?
>
> Yes, I've broken and fixed this way of invoking for files that import `make-test-python.nix`, but not yet for `testing-python.nix`. I'll restore the ugly workaround for "`nix-build <test.nix>`" that I've cleaned up.
>
> `nix-build -A nixosTests.*`, hydra and ofborg have continued to work as usual.

Alright! Can I ask you to restart the tests on Hydra for this PR? I cleaned up a lot of stuff and I think we are more or less good excluding already failing tests.
