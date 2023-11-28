From: "tx00100xt" <tx00100xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Tue, 28 Nov 2023 18:16:46 +0000
Message-ID: <249156.c1830424311@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1830424311
X-GitHub-Login: tx00100xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.
There is an error in the default.nix file. Checksums do not match.
>unpacking source archive /build/v1.10.6.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/rvfrs7xfkj8f2svc9hky4smlbqnfyal4-source.drv':
         specified: sha256-6qmzpbFD4N0DDY66DC5vJWkO5SyTbZ6KNZh7R/+PltQ=
            got:    sha256-cAuld8msbKKVCslvgh71MSH57IivZ1l6agYIcCoDgQc=
error: 1 dependencies of derivation '/nix/store/fca1spd75mc24fvadj8p2qf7ifmcyw90-serioussam-1.10.6.drv' failed to build
>

To make it easier, I made the archive with fix's. Before that, I tested everything on a virtual machine, made patches to search for the libvorbisfile library. Result on video: (click on the picture to watch the video)
[![Watch the video](https://img.youtube.com/vi/w25xcUeHX-4/hqdefault.jpg)](https://youtu.be/w25xcUeHX-4)
Archive in attachment.
[serioussam.tar.gz](https://github.com/NixOS/nixpkgs/files/13491569/serioussam.tar.gz)
