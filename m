From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coreboot Toolchain fails to Build (gnat broken?)
Date: Tue, 16 Aug 2022 19:55:08 +0000
Message-ID: <174982.c1217096184@nixpkgs.nixlore.dev>
In-Reply-To: <174982@nixpkgs.nixlore.dev>
References: <174982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174982#issuecomment-1217096184
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GNAT issue was caused in #182414 by:

[bc640dc8832ed48d8880b36caac99af0558c8536] gnatboot: 11.2.0-4 -> 12.1.0-2

See also #186482.
