From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-image: cast baseImageFreeSpace to str
Date: Sun, 01 Aug 2021 19:09:25 +0000
Message-ID: <132345.c890570952@nixpkgs.nixlore.dev>
In-Reply-To: <132345@nixpkgs.nixlore.dev>
References: <132345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132345#issuecomment-890570952
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build nixos/release.nix -A ova.x86_64-linux
...
/nix/store/z1pvfmhfksm16qr1yp2jrfwmp6zc7rpn-nixos-ova-21.11pre130979.gfedcba-x86_64-linux
```

That looks good.
