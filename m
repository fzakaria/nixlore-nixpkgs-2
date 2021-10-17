From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: support building on musl
Date: Sun, 17 Oct 2021 19:03:42 +0000
Message-ID: <141971.c945177256@nixpkgs.nixlore.dev>
In-Reply-To: <141971@nixpkgs.nixlore.dev>
References: <141971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141971#issuecomment-945177256
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets further, but still broken:

```
aa_DJ.UTF-8...cannot create temporary file: /build/nix/store/2zchy9mdx3kk166i98cx5sriq2c1bdsn-glibc-2.33-55/lib/locale/locale-archive.yit4KF: No such file or directory
```

(Building `pkgsCross.aarch64-multiplatform.glibcLocales` from x86_64-linux.)
