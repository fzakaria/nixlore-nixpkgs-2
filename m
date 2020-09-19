From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Sat, 19 Sep 2020 20:58:25 +0000
Message-ID: <94097.c695355399@nixpkgs.nixlore.dev>
In-Reply-To: <94097@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#issuecomment-695355399
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Layout looks correct now.

```
$ tree $(nix-build -A interception-tools-plugins.dual-function-keys)
/nix/store/bzmyiyb6a4l9l9mbd4bpg30v29pw8ig4-dual-function-keys-1.1.0
├── bin
│   └── dual-function-keys
└── share
    └── man
        └── man1
            └── dual-function-keys.1.gz
```
