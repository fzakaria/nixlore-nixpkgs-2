From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: 1.9.1 -> 1.9.2
Date: Sun, 06 Aug 2023 03:21:01 +0000
Message-ID: <244200.r1564053571@nixpkgs.nixlore.dev>
In-Reply-To: <244200@nixpkgs.nixlore.dev>
References: <244200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244200#pullrequestreview-1564053571
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get a hash mismatch when building this:
```
trying https://github.com/OctoPrint/OctoPrint/archive/1.9.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5765k    0 5765k    0     0  5303k      0 --:--:--  0:00:01 --:--:-- 4710k
unpacking source archive /build/1.9.2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/awg1dr43bhabzbypx50csnqrxcmp6b33-source.drv':
         specified: sha256-GrL11iOd45uKwu2R3NwZG5v/SqRbyF7QCU0qvwC/w1A=
            got:    sha256-DSngV8nWHNqfPEBIfGq3HQeC1p9s6Q+GX+LcJiAiS4E=
```
