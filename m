From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Fri, 25 Jun 2021 10:11:15 +0000
Message-ID: <127736.c868392330@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-868392330
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the next error
```
+ eval '_callImplicitHook 0 failureHook'
  export NIX_CFLAGS_COMPILE+=" -frandom-seed=$(
         ^~~~~~~~~~~~~~~~~~~~
/nix/store/pr6nzbscdpg94yvr151lrif2kg0csx7b-reproducible-builds.sh:5: fatal: += not allowed in assignment
```
