From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mat2: fix nautilus-extension
Date: Tue, 08 Feb 2022 10:47:06 +0000
Message-ID: <157544.c1032468521@nixpkgs.nixlore.dev>
In-Reply-To: <157544@nixpkgs.nixlore.dev>
References: <157544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157544#issuecomment-1032468521
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i never used it before, and usure if that is what you want:
```
$  nix store diff-closures /nix/store/5y2bfb50pd0izvcmh9hdmckr74l4dmz6-python3.9-mat2-0.12.3/bin/mat2  /nix/store/hqyidcdjpfgfqx8s70qhm2s6hjbm6966-python3.9-mat2-0.12.3/bin/mat2
glibc: 2.33-62 → 2.33-108, +157.0 KiB
gnutls: 3.7.2 → 3.7.3, +35.9 KiB
util-linux: 2.37.2 → 2.37.3
```
