From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 02:08:17 +0000
Message-ID: <256884.c1732795703@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1732795703
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg CI is failing (https://github.com/NixOS/nixpkgs/pull/256884/checks?check_run_id=17064698231) with hash mismatch:

```
unpacking source archive /private/tmp/nix-build-source.drv-0/v1.2.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/sabf5khb6gcvf28p88qbffc4mgdnqyq0-source.drv':
         specified: sha256-5Fz/ID7xKbt6pq2B5/MOS6f2xUnKGvmNAYuPboPwKJY=
            got:    sha256-w5WWvLXldg4C9jlErzvk5wsDVT2RwuAxiDPmObdDNqg=
```
