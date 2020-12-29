From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Tue, 29 Dec 2020 17:34:38 +0000
Message-ID: <107872.c752175866@nixpkgs.nixlore.dev>
In-Reply-To: <107872@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#issuecomment-752175866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107872` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.xdot
- xdot (python38Packages.xdot)
- python39Packages.xdot

Please add ``doCheck = false;`` and a pythonImportsCheck.
```
python37Packages.xdot.log
181:Ran 0 tests in 0.000s

xdot.log
181:Ran 0 tests in 0.000s

python39Packages.xdot.log
181:Ran 0 tests in 0.000s
```
