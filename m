From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Sun, 31 Jul 2022 16:07:00 +0000
Message-ID: <146751.c1200453154@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#issuecomment-1200453154
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated to asusctl 4.3.0. The unit tests are fixed in this release, so I enabled `doCheck` again +1 The binaries are working fine locally. @kravemir could you have another look?

It works ok - cherry-picked on top of 1e5d0fbd82f0f1370c70026d255deda2d9c8a585 (current nixos-22.05) - tested LED modes and brightness commands. And, version:

```
❯ asusctl -v
App and daemon versions:
      asusctl v4.3.0
        asusd v4.3.0

Component crate versions:
    rog-anime v1.3.5
     rog-aura v1.2.0
     rog-dbus v4.2.0
 rog-profiles v1.1.3
rog-supported v4.2.1

Product family: ROG Strix
Board name: G513QY
```
