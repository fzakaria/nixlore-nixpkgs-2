From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 00:10:58 +0000
Message-ID: <217585.c1439254029@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1439254029
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217585` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- tbb_2020_3
- tbb_2021_8

Content looks good:
```
[nix-shell:~/.cache/nixpkgs-review/pr-217585-2]$ tree results/*
results/tbb_2020_3
└── lib
    ├── libtbbmalloc_proxy.so
    ├── libtbbmalloc_proxy.so.2
    ├── libtbbmalloc.so
    ├── libtbbmalloc.so.2
    ├── libtbb.so
    └── libtbb.so.2
results/tbb_2021_8
├── lib
│   ├── libtbbmalloc_proxy.so -> libtbbmalloc_proxy.so.2
│   ├── libtbbmalloc_proxy.so.2 -> libtbbmalloc_proxy.so.2.8
│   ├── libtbbmalloc_proxy.so.2.8
│   ├── libtbbmalloc.so -> libtbbmalloc.so.2
│   ├── libtbbmalloc.so.2 -> libtbbmalloc.so.2.8
│   ├── libtbbmalloc.so.2.8
│   ├── libtbb.so -> libtbb.so.12
│   ├── libtbb.so.12 -> libtbb.so.12.8
│   └── libtbb.so.12.8
└── share
    └── doc
        └── TBB
            └── README.md

4 directories, 10 files
```
