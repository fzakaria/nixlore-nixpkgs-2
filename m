From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Wed, 04 Jan 2023 10:09:56 +0000
Message-ID: <208483.c1370726970@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#issuecomment-1370726970
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000, I'm wondering if it would be better to refactor this and do a Pull Request for each library:

- `libaes_siv` - An RFC5297-compliant C implementation of AES-SIV
- `libent` - Cross-platform wrapper around getentropy
- `murmur3` - C port of Murmur3 hash
- `softfloat3` - C implementation of binary floating-point
- `urcrypt` - A library of cryptography routines used by urbit jets

or do you prefer keep them into `urbit` namespace?
