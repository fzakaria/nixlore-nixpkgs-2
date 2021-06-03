From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perl.perl-cross-src: 2021-03-21 -> 1.3.6
Date: Thu, 03 Jun 2021 14:38:44 +0000
Message-ID: <125182.r675358389@nixpkgs.nixlore.dev>
In-Reply-To: <125182@nixpkgs.nixlore.dev>
References: <125182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125182#pullrequestreview-675358389
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm it builds fine on plain NixOS, even on my old setup:
```
[nix-shell:~/.cache/nixpkgs-review/pr-125182]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 20.09.3881.d202d4e491a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3881.d202d4e491a"`
 - nixpkgs: `/home/nixos/.cache/nixpkgs-review/pr-125182/nixpkgs`
```
Result of `nixpkgs-review pr 125182` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- perldevel

What can I do to test crossbuild on NetBSD?
