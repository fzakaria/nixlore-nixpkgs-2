From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.5.0 -> 2.6.1
Date: Wed, 15 Feb 2023 09:04:37 +0000
Message-ID: <213990.r1299075577@nixpkgs.nixlore.dev>
In-Reply-To: <213990@nixpkgs.nixlore.dev>
References: <213990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213990#pullrequestreview-1299075577
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested after cherry-picking to b6e8ebef1966ec47edc3f1e92f3ccf6f82d0c7c4:

* builds on aarch64-linux
* fixes build on [armv7l-linux](https://hydra.armv7l.xyz/build/3882)
* systemd-initrd-luks-tpm2 test is passing on x86_64-linux

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
