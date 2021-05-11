From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Tue, 11 May 2021 19:10:18 +0000
Message-ID: <122607.c839021427@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#issuecomment-839021427
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122607` at bdbbc13b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.auditwheel
- python39Packages.auditwheel

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/auditwheel/default.nix:40:16:
```
   |
40 |     homepage = https://github.com/pypa/auditwheel;
   |                ^
```
--------

Result of `nixpkgs-review pr 122607` at bdbbc13b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.auditwheel
- python39Packages.auditwheel

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/auditwheel/default.nix:40:16:
```
   |
40 |     homepage = https://github.com/pypa/auditwheel;
   |                ^
```
