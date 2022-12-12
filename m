From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Mon, 12 Dec 2022 12:17:12 +0000
Message-ID: <205770.c1346379739@nixpkgs.nixlore.dev>
In-Reply-To: <205770@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#issuecomment-1346379739
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR tested manually by:

* building package tests
```
nix-build -A proj.tests
/nix/store/q7m0n76ly54448mj63sg96w4y0kb07gq-proj-tests
/nix/store/xji5axns028xyjdnd7aw78gb955b9k3f-python3.10-pyproj-3.4.0
```
