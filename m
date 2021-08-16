From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: init at 3.1.0
Date: Mon, 16 Aug 2021 18:36:26 +0000
Message-ID: <134306.c899731123@nixpkgs.nixlore.dev>
In-Reply-To: <134306@nixpkgs.nixlore.dev>
References: <134306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134306#issuecomment-899731123
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system it doesn't install anything in bin/ that doesn't belong there: 
```
$ tree
.
├── bin
│   └── soupault
├── lib
│   └── ocaml
│       └── 4.12.0
│           └── site-lib
│               └── soupault
│                   ├── dune-package
│                   ├── META
│                   └── opam
└── share
    └── doc
        └── soupault
            ├── LICENSE
            └── README.md

9 directories, 6 files
```
