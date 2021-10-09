From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poetry: 1.1.8 -> 1.1.11
Date: Sat, 09 Oct 2021 23:54:42 +0000
Message-ID: <138601.c939378020@nixpkgs.nixlore.dev>
In-Reply-To: <138601@nixpkgs.nixlore.dev>
References: <138601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138601#issuecomment-939378020
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
trying https://github.com/python-poetry/poetry/archive/1.1.11.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   128  100   128    0     0    876      0 --:--:-- --:--:-- --:--:--   876
100 2310k    0 2310k    0     0  3850k      0 --:--:-- --:--:-- --:--:-- 58.0M
unpacking source archive /build/1.1.11.tar.gz
hash mismatch in fixed-output derivation '/nix/store/1vq7wdisnyqy9cvm2km91q01fgfb6077-source':
  wanted: sha256:17yi15jp32v5vc9aarxkncz3jd0s4bqw8p26yyf4swdvafig0qab
  got:    sha256:1f3y3gav2snvcf2h9mbkinvnlcyl9kndf6bh6j0vxkxzlmb4zilx
```

Fixed in #141037.
