From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: fix darwin build
Date: Fri, 02 Sep 2022 12:42:28 +0000
Message-ID: <189446.c1235457671@nixpkgs.nixlore.dev>
In-Reply-To: <189446@nixpkgs.nixlore.dev>
References: <189446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189446#issuecomment-1235457671
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj oh, is this good enough?

```
from vapoursynth import core
print("---")
print(core.version())
print("---")
```

```
$ vspipe foo.vpy -
---
VapourSynth Video Processing Library
Copyright (c) 2012-2022 Fredrik Mellbin
Core R59
API R4.0
API R3.6
Options: -

---
Failed to retrieve output node. Invalid index specified?
```
