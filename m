From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: helix
Date: Mon, 04 Jul 2022 01:09:40 +0000
Message-ID: <146828.c1173225387@nixpkgs.nixlore.dev>
In-Reply-To: <146828@nixpkgs.nixlore.dev>
References: <146828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146828#issuecomment-1173225387
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed helix via this package and ran `hx -g fetch` and it complains about the helix runtiem directory being read only...

```
Error: Failed to fetch some grammar(s)

Caused by:
    0: Could not create grammar directory "/nix/store/k2w2nr3x2d9yhm3lj2xn3v43kx9wga3q-helix-22.03/lib/runtime/grammars/sources/toml"
    1: Read-only file system (os error 30)
```
