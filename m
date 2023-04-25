From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference on `xgcc-*-libgcc` package
Date: Tue, 25 Apr 2023 08:24:01 +0000
Message-ID: <227981.c1521380207@nixpkgs.nixlore.dev>
In-Reply-To: <227981@nixpkgs.nixlore.dev>
References: <227981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227981#issuecomment-1521380207
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you looking for: `glibc.libgcc`?

That was easy:

```ShellSession
$ nix why-depends github:nixos/nixpkgs/5f57c2e#hello github:nixos/nixpkgs/5f57c2e#glibc.libgcc
/nix/store/jfyz86p3fgpadwxc16gzvwar6sh42gvw-hello-2.12.1
└───/nix/store/qgfa76mgh1m1376npkwbmlsdwycl96k1-glibc-2.35-224
    └───/nix/store/inc9pp65rs7nxi3pv0mm35kj4arp9v67-xgcc-12.2.0-libgcc
```

Thanks a lot @wegank 🙏🏻
