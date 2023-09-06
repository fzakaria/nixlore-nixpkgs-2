From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix linking against GCC libs for non-GCC
Date: Wed, 06 Sep 2023 22:32:33 +0000
Message-ID: <192459.r1614313078@nixpkgs.nixlore.dev>
In-Reply-To: <192459@nixpkgs.nixlore.dev>
References: <192459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192459#pullrequestreview-1614313078
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```sh
$ nix shell .#clang -c c++ foo.cpp && ldd a.out | grep libstd
	libstdc++.so.6 => /nix/store/5xprvzsxa8b1qlzy4yc9kgws1zwrnqjq-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007ff21e896000)
```

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
