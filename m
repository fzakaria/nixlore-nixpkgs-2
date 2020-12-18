From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 22:49:24 +0000
Message-ID: <107126.c748356445@nixpkgs.nixlore.dev>
In-Reply-To: <107126@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#issuecomment-748356445
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> x86_64-darwin

all packages currently do not build on master:
```
~ hydra-check --channel master  diffoscope --arch x86_64-darwin --short
Build Status for diffoscope.x86_64-darwin on master
✖ (Dependency failed) diffoscope-163 from 2020-12-12 - https://hydra.nixos.org/build/132755775

~ hydra-check --channel master  python38Packages.osc --arch x86_64-darwin --short
Build Status for python38Packages.osc.x86_64-darwin on master
✖ (Failed) python3.8-osc-0.170.0 from 2020-12-11 - https://hydra.nixos.org/build/132700478

```

means that nothing new broke :+1:
