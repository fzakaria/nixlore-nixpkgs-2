From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.python-lz4` build failure on x86_64-linux as of `58227ccc`
Date: Fri, 03 Mar 2023 23:24:41 +0000
Message-ID: <219147.c1454257380@nixpkgs.nixlore.dev>
In-Reply-To: <219147@nixpkgs.nixlore.dev>
References: <219147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219147#issuecomment-1454257380
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed from your build log derivation hash is different
when i try building using flakes
```
nix build github:nixos/nixpkgs?rev=58227cccc64185d0d91541f958252efd2b2dff06#python39Packages.python-lz4
```

i  get same derivation has as with `nix-build` and both build

@samuela can you try building using above command ?  Flakes should guarantee that inputs are the same
