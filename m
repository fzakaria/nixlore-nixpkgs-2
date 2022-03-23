From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hoogleLocal: build database locally
Date: Wed, 23 Mar 2022 09:49:58 +0000
Message-ID: <165337.c1076164638@nixpkgs.nixlore.dev>
In-Reply-To: <165337@nixpkgs.nixlore.dev>
References: <165337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165337#issuecomment-1076164638
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
importing builtin packages
importing other packages
building hoogle database
Starting generate
[14/256] appar... 0.02s
[26/256] base-compat-batteries... 0.03s
[55/256] containers... 0.31s
[88/256] ghc... 2.25s
[118/256] insert-ordered-containers... 0.01s
[140/256] mtl... 0.03s
[172/256] resourcet... 0.01s
[223/256] tls... 0.05s
[257/256] zlib... 0.03s

Found 486 warnings when processing items
Reordering items... 0.04s
Writing tags... 0.23s
Writing names... 0.08s
Writing types... 1.18s
Took 12.85s
```

```
> du -hs /nix/store/a46n0k3b32n8vzb49a0dakzmbgijxx9h-hoogle-with-packages
51M	/nix/store/a46n0k3b32n8vzb49a0dakzmbgijxx9h-hoogle-with-packages
```
