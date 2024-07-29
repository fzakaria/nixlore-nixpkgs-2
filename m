From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin doesn't support separateDebugInfo (a fact which is also undocumented)
Date: Mon, 29 Jul 2024 20:06:29 +0000
Message-ID: <203380.c2256800258@nixpkgs.nixlore.dev>
In-Reply-To: <203380@nixpkgs.nixlore.dev>
References: <203380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203380#issuecomment-2256800258
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For rust, one can specify `RUSTFLAGS='-C split-debuginfo=packed'` and the debug information is then put into a `.dSYM` directory that can easily be included in `$out` and seems to work.

https://github.com/NixOS/nixpkgs/issues/262131
