From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: unpin kernel
Date: Wed, 08 Feb 2023 09:05:11 +0000
Message-ID: <215274.c1422259976@nixpkgs.nixlore.dev>
In-Reply-To: <215274@nixpkgs.nixlore.dev>
References: <215274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215274#issuecomment-1422259976
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked difference between `cryptodev-linux-1.12-5.15.92/include/crypto/cryptodev.h` and `cryptodev-linux-1.12-6.1.10/include/crypto/cryptodev.h`, they are identical and they are the only parts of `cryptodev` exposed to userland packages. Unpinning the kernel is fine, just add an explanation about this in the commit message.
