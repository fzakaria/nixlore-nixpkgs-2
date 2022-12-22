From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp: remove at 3.1.4
Date: Thu, 22 Dec 2022 14:07:08 +0000
Message-ID: <207213.c1362879932@nixpkgs.nixlore.dev>
In-Reply-To: <207213@nixpkgs.nixlore.dev>
References: <207213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207213#issuecomment-1362879932
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you
**It makes my test pass**. :+1: 

```bash
# `inputs.nixpkgsClin.url = "github:vbgl/nixpkgs/clasp-is-clingo"`
nix build --refresh 'github:riinr/flake-crown?dir=pkgsRev/example'#nixpkgsClin
```

I updated the lock file to be sure no other change fixed the issue before this PR, and as expected, other branches still not pass in the test. :+1: 

```bash
nix build --refresh 'github:riinr/flake-crown?dir=pkgsRev/example'#nixpkgsMast
nix build --refresh 'github:riinr/flake-crown?dir=pkgsRev/example'#nixpkgs2211
```
