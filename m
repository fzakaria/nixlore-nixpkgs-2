From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11vnc: remove extraneous preConfigure
Date: Sat, 13 Aug 2022 12:54:48 +0000
Message-ID: <186432.r1071949766@nixpkgs.nixlore.dev>
In-Reply-To: <186432@nixpkgs.nixlore.dev>
References: <186432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186432#pullrequestreview-1071949766
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 186432` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- virtscreen
- x11vnc
```
old/
├── bin
│   └── x11vnc
└── share
    ├── applications
    │   └── x11vnc.desktop
    └── man
        └── man1
            └── x11vnc.1.gz
new/
├── bin
│   └── x11vnc
└── share
    ├── applications
    │   └── x11vnc.desktop
    └── man
        └── man1
            └── x11vnc.1.gz
```
LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
