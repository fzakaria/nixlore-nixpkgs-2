From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 09 Jan 2023 13:16:05 +0000
Message-ID: <209870.c1375611628@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1375611628
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success!  This builds at commit 42c4b81439439e184c2d3edb0a8ae17bdf9474f8:

```
nix build -f . -L --argstr system powerpc64le-linux gcc
```

I'll let ofborg do x86 and aarch64 overnight.
