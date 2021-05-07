From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 12:38:29 +0000
Message-ID: <122014.c834340008@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834340008
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Also, is `aarch64-linux` big endian? I can never remember for the ARM architectures :) If so, you will probably also have to define `BYTE_ORDER_BIG_ENDIAN=1`. See https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/crc32c_config.h#L9)
