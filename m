From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecwolf: init at 1.3.3
Date: Mon, 26 Jul 2021 21:09:14 +0000
Message-ID: <131593.c887028320@nixpkgs.nixlore.dev>
In-Reply-To: <131593@nixpkgs.nixlore.dev>
References: <131593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131593#issuecomment-887028320
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should in the result folder be another directory? Usually there's immediately the bin/ (or other directories):
```
$ tree -l results/
results/
└── ecwolf -> /nix/store/ing5vrkaj3ilv6m0wfk7s120kyrd68l1-ecwolf-1.3.3
    ├── bin
    │   └── ecwolf
    └── share
        ├── applications
        │   └── ecwolf.desktop
        └── ecwolf
            └── ecwolf.pk3

5 directories, 3 files
```
