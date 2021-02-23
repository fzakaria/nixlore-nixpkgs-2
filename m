From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Tue, 23 Feb 2021 23:02:38 +0000
Message-ID: <114181.c784575410@nixpkgs.nixlore.dev>
In-Reply-To: <114181@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#issuecomment-784575410
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114181` at 50230a48 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.ring_doorbell

  2 packages built:

- python37Packages.ring_doorbell <https://gist.github.com/15eca070955845e84862814c63efab18>
- python38Packages.ring_doorbell <https://gist.github.com/27b8b2c1f59030a68125861cd246801b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ring_doorbell/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 114181` at 50230a48 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.ring_doorbell

  2 packages built:

- python37Packages.ring_doorbell <https://gist.github.com/c776f55d1bd05b6cc8703045c17ba22a>
- python38Packages.ring_doorbell <https://gist.github.com/de0592df4c903e5c128024f361d2bd89>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ring_doorbell/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl2;
   |     ^
```
