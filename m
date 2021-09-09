From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableDebugging` does not work anymore: `error: attribute 'override' missing`
Date: Thu, 09 Sep 2021 17:32:19 +0000
Message-ID: <136756.c916298194@nixpkgs.nixlore.dev>
In-Reply-To: <136756@nixpkgs.nixlore.dev>
References: <136756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136756#issuecomment-916298194
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce with stable Nix (2.3.14):
```
$ NIX_PATH=nixpkgs=. nix-build -E 'with import <nixpkgs> {}; enableDebugging hello'
error: attribute 'override' missing, at /home/src/nixpkgs/pkgs/stdenv/adapters.nix:210:5
```
