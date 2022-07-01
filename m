From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.23.1 -> 1.23.2
Date: Fri, 01 Jul 2022 17:03:02 +0000
Message-ID: <179821.c1172545949@nixpkgs.nixlore.dev>
In-Reply-To: <179821@nixpkgs.nixlore.dev>
References: <179821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179821#issuecomment-1172545949
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recursion issue with nixpkgs review dueto sage


```
       … while evaluating the attribute 'installPhase' of the derivation 'sage-9.6'

       at /home/jk/.cache/nixpkgs-review/pr-179821-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while querying the derivation named 'sage-9.6'
```
