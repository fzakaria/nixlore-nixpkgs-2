From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: fix sha256 for x86_64-linux/aarch64-linux
Date: Tue, 10 May 2022 17:29:46 +0000
Message-ID: <172284.c1122677012@nixpkgs.nixlore.dev>
In-Reply-To: <172284@nixpkgs.nixlore.dev>
References: <172284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172284#issuecomment-1122677012
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran the build again and now it's:

```
error: hash mismatch in fixed-output derivation '/nix/store/0mvrnnb16xg0wdidb2h9d3x2rk0fly5r-envoy-1.21.1-deps.tar.gz.drv':
         specified: sha256-Bu9inDqBU73E2Pd+phqikakdyOGMtr7l+Yh9uYGyTEw=
            got:    sha256-23Z6SbKnbah/NCrdMrXhrNFFASd/8xRH3fSyIE++heA=
error: 1 dependencies of derivation '/nix/store/iradkgzbgvix37zzsfaairmlgxlc1cxg-envoy-1.21.1.drv' failed to build
```

So don't think this is gonna keep working in any way or form like this.

Maybe there's some timestamp that's hidden somewhere?
