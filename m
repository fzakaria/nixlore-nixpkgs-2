From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_metals:_0.10.7_=E2=86=92_0.10.8?=
Date: Tue, 02 Nov 2021 15:45:52 +0000
Message-ID: <143510.c957861548@nixpkgs.nixlore.dev>
In-Reply-To: <143510@nixpkgs.nixlore.dev>
References: <143510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143510#issuecomment-957861548
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer @contrun, can reproduce locally. The hash changed and what I hadn't noticed is tat it is specifically about the `metals-deps` rather than `metals` itself. Will open a new PR.

```
error: hash mismatch in fixed-output derivation '/nix/store/c2vpmdah2na6xx5i8413f10mp6gqy7p2-metals-deps-0.10.8.drv':
         specified: sha256-xTJ+N/aYMEzAQnu1wwWQ/nGRMYiEMfNPiuUFHcFbU4c=
            got:    sha256-K/Pjo5VD9w4knelK0YwXFoZOzJDzjzlMjHF6fJZo524=
error: 1 dependencies of derivation '/nix/store/iblqkf6v0yr78kpc7p792lycfdw9xaj0-metals-0.10.8.drv' failed to build
```
