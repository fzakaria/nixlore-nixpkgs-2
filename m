From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra{,-bin}: 10.3 -> 10.3.1
Date: Mon, 19 Jun 2023 22:12:47 +0000
Message-ID: <238650.c1597826654@nixpkgs.nixlore.dev>
In-Reply-To: <238650@nixpkgs.nixlore.dev>
References: <238650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238650#issuecomment-1597826654
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it needs some additional patching, the build fails on my machine while `Running init scripts` with `Connection error! java.net.UnknownHostException: raw.githubusercontent.com`

Result of `nixpkgs-review pr 238650` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ghidra

  1 package built:

- ghidra-bin
