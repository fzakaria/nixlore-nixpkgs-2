From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to overwrite /lib/firmware/ath11k/WCN6855/hw2.0/board-2.bin with a custom file / update ath11k
Date: Sat, 17 Dec 2022 10:34:51 +0000
Message-ID: <206381.c1356162492@nixpkgs.nixlore.dev>
In-Reply-To: <206381@nixpkgs.nixlore.dev>
References: <206381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206381#issuecomment-1356162492
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like it does work however the files end up being compressed with xz and for some reason the kernel will only load them uncompressed (i confirmed this by testing the firmware on arch iso)
