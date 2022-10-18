From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 19:54:51 +0000
Message-ID: <191665.c1282929317@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#issuecomment-1282929317
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, a difference of about a dozen in either direction can be expected because of flaky tests. (when iterating on just the tests; not mass rebuilds.)

This one is definitely disk related: https://hydra.nixos.org/build/195762585/nixlog/12
This is a No such file or directory error, so that could also be image related: https://hydra.nixos.org/build/195762446/nixlog/3
This has a firmware error; could be EFI related: https://hydra.nixos.org/build/195764414/nixlog/1
