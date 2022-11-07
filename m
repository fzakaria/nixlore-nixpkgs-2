From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: 0.5.5 -> 1.0.0, fix issues
Date: Mon, 07 Nov 2022 01:53:19 +0000
Message-ID: <199892.c1304981425@nixpkgs.nixlore.dev>
In-Reply-To: <199892@nixpkgs.nixlore.dev>
References: <199892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199892#issuecomment-1304981425
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on macOS 13.0 on an M1 Mac Mini with

```
nix-build -A pkgs.zfp
result/bin/zfp --help
```

Build was successful and help text was displayed.

(which also implicitly runs some of the unit tests, which all passed).
