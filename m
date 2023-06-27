From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Tue, 27 Jun 2023 10:02:15 +0000
Message-ID: <239969.c1609188242@nixpkgs.nixlore.dev>
In-Reply-To: <239969@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#issuecomment-1609188242
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiles, and I even added blas and lapack overriding support as requested at https://github.com/NixOS/nixpkgs/issues/206866 . Currently I test cross compilation of it using:

```
nix build -Lf. pkgsCross.armv7l-hf-multiplatform.python3.pkgs.scipy
```
