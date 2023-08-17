From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt,xorg.{xorgproto,libxcb}: Fix windows cross
Date: Thu, 17 Aug 2023 01:04:14 +0000
Message-ID: <249656.rc1296571501@nixpkgs.nixlore.dev>
In-Reply-To: <249656.rc1296570925@nixpkgs.nixlore.dev>
References: <249656@nixpkgs.nixlore.dev> <249656.rc1296570925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249656#discussion_r1296571501
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix

```
$ tree result
result
├── bin
│   └── libcrypt-2.dll
├── include
│   └── crypt.h
└── lib
    ├── libcrypt.dll.a
    ├── libcrypt.la
    └── pkgconfig
        ├── libcrypt.pc
        └── libxcrypt.pc
```
