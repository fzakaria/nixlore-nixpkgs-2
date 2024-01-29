From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_replace_`lib/${python.libPrefix}/site?= =?utf-8?q?-packages`_with_its_sh=E2=80=A6?=
Date: Mon, 29 Jan 2024 13:14:45 +0000
Message-ID: <222817.c1914674132@nixpkgs.nixlore.dev>
In-Reply-To: <222817@nixpkgs.nixlore.dev>
References: <222817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222817#issuecomment-1914674132
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from ofborg:
```
 error: attribute 'sitePackage' missing

       at /ofborg/checkout/3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/development/python-modules/selenium/default.nix:37:23:

           36|   postInstall = ''
           37|     DST_PREFIX=$out/${python.sitePackage}/selenium/webdriver/
             |                       ^
           38|     DST_REMOTE=$DST_PREFIX/remote/
       Did you mean sitePackages?
```
