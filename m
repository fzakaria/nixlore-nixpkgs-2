From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Mon, 11 Apr 2022 02:26:46 +0000
Message-ID: <168199.c1094479804@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1094479804
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ uname -m
ppc64le
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-shell -I nixpkgs=. -p hello --command hello
Hello, world!
```

Note that to use the bootstrap you also need [this](https://github.com/a-m-joseph/nixpkgs/commit/ebc159237e7cb5c5059d5d54c609084d3726d1d9) commit, which I have not yet submitted because I'm not totally clear on why it is necessary.
