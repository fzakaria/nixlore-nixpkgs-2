From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Wed, 22 Dec 2021 02:43:42 +0000
Message-ID: <151484.c999241043@nixpkgs.nixlore.dev>
In-Reply-To: <151484@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#issuecomment-999241043
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it works for me on `aarch64-darwin`:

```
$ nix-shell -p coreutils -I nixpkgs=https://github.com/nixos/nixpkgs/archive/f3b75348cf337be70d58f3d3678bc5aa7081ed12.tar.gz --run 'uname -p'
arm
```

However, it took hours to build.
