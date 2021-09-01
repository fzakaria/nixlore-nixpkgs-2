From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: enableParallelBuilding
Date: Wed, 01 Sep 2021 21:47:06 +0000
Message-ID: <136234.c910799498@nixpkgs.nixlore.dev>
In-Reply-To: <136234@nixpkgs.nixlore.dev>
References: <136234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136234#issuecomment-910799498
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```sh
for i in $(seq 10); do nix-build . -A tk --no-out-link --check || break; done
```
on x86 with 32 cores works fine.

aarch64 build with 6 cores succeeds too.
