From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: build pbkdf2-sha512 binary in its own derivation
Date: Wed, 08 Feb 2023 04:43:33 +0000
Message-ID: <215243.c1421993266@nixpkgs.nixlore.dev>
In-Reply-To: <215243@nixpkgs.nixlore.dev>
References: <215243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215243#issuecomment-1421993266
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ideally, instead of bundling OpenSSL in the initrd, we could make a small (static?) binary in e.g. pure Rust, which would arguably be smaller.

I can post a PoC of this some time tomorrow, but I also would rather this merged in the interim as we discuss alternatives like yours and mine.
