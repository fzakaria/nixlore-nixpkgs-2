From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unhandled exception in Pinta 2.0.2 at launch
Date: Tue, 22 Feb 2022 14:09:05 +0000
Message-ID: <161373.c1047833419@nixpkgs.nixlore.dev>
In-Reply-To: <161373@nixpkgs.nixlore.dev>
References: <161373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161373#issuecomment-1047833419
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is missing:
```
[nix-shell:/nix/store/clvis3z8dvvp1mc8cjg4vf9ffk5wnfcx-Pinta-2.0.2/share]$ tree
.
├── applications
│   └── pinta.desktop
├── icons
│   └── hicolor
│       ├── 16x16
│       │   └── apps
│       │       └── pinta.png
│       ├── 22x22
│       │   └── apps
│       │       └── pinta.png
│       ├── 24x24
│       │   └── apps
│       │       └── pinta.png
│       ├── 32x32
│       │   └── apps
│       │       └── pinta.png
│       ├── 96x96
│       │   └── apps
│       │       └── pinta.png
│       └── scalable
│           └── apps
│               └── pinta.svg
├── locale
// snip
├── man
│   └── man1
│       └── pinta.1.gz
├── metainfo
│   └── pinta.appdata.xml
└── pixmaps
    └── pinta.xpm
```
