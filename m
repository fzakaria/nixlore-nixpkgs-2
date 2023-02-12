From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sun, 12 Feb 2023 23:36:43 +0000
Message-ID: <215699.c1427164658@nixpkgs.nixlore.dev>
In-Reply-To: <215699@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#issuecomment-1427164658
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should ~I~ we ignore Darwin failure?

```
error: building of '/nix/store/64gbskxarzv0nm4zbv7ijhhfiqkvb47j-llvm-11.1.0.drv!lib,out' from .drv file timed out after 3600 seconds
```

Timed out as expected, but I can test on master.
