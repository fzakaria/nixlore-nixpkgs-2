From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wolfssl: 5.5.4 -> 5.6.3
Date: Tue, 01 Aug 2023 20:56:19 +0000
Message-ID: <239027.c1661081010@nixpkgs.nixlore.dev>
In-Reply-To: <239027@nixpkgs.nixlore.dev>
References: <239027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239027#issuecomment-1661081010
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And `libubox-mbedtls` now uses `getrandom` which macos doesn't have, so same there too.

I bet we were the only people on the planet building these for macos anyway.
