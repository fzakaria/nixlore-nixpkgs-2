From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poweralertd: init at 0.1.0
Date: Tue, 16 Mar 2021 22:49:50 +0000
Message-ID: <105165.r613787733@nixpkgs.nixlore.dev>
In-Reply-To: <105165@nixpkgs.nixlore.dev>
References: <105165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105165#pullrequestreview-613787733
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't build, probably because of https://github.com/NixOS/nixpkgs/issues/115397

```
these 3 derivations will be built:
  /nix/store/w2rl7k1iq8cxnsn1i8nkvfqsnkvh0vx1-0.1.0.tar.gz.drv
  /nix/store/bddr62gq5wnyqzn8qr9zfvi9bfgjvnv8-poweralertd-0.1.0.drv
  /nix/store/fcnm0xxp4yjr928y41c7hbxpw63b5854-review-shell.drv
building '/nix/store/w2rl7k1iq8cxnsn1i8nkvfqsnkvh0vx1-0.1.0.tar.gz.drv'...


trying https://git.sr.ht/~kennylevinsen/poweralertd/archive/0.1.0.tar.gz
trying https://git.sr.ht/~kennylevinsen/poweralertd/archive/0.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
                                 Dload  Upload   Total   Spent    Left  Speed
100 39484    0 39484    0     0   264k      0 --:--:-- --:--:-- --:--:--  264k
100 39484    0 39484    0     0   264k      0 --:--:-- --:--:-- --:--:--  264k
hash mismatch in fixed-output derivation '/nix/store/dalkdaz6rwi9an09q12s0vbv0wijz30l-0.1.0.tar.gz':
  wanted: sha256:11b0lgrp7kyysvc8gh8w37ydig74j2bg0y885ir73w3pym6sy65a
  got:    sha256:16navzl54b42qasvi3ygqgikih3rxh9af0rakwpi7dz6xw646vn2
cannot build derivation '/nix/store/bddr62gq5wnyqzn8qr9zfvi9bfgjvnv8-poweralertd-0.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fcnm0xxp4yjr928y41c7hbxpw63b5854-review-shell.drv': 1 dependencies couldn't be built
```
