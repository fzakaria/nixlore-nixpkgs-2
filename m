From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Tue, 12 Dec 2023 06:48:48 +0000
Message-ID: <258261.r1776728603@nixpkgs.nixlore.dev>
In-Reply-To: <258261@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#pullrequestreview-1776728603
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- translatelocally-models.is-en-tiny

  21 packages built:

- translatelocally
- translatelocally-models.bg-en-tiny
- translatelocally-models.cs-en-base
- translatelocally-models.cs-en-tiny
- translatelocally-models.de-en-base
- translatelocally-models.de-en-tiny
- translatelocally-models.en-bg-tiny
- translatelocally-models.en-cs-base
- translatelocally-models.en-cs-tiny
- translatelocally-models.en-de-base
- translatelocally-models.en-de-tiny
- translatelocally-models.en-es-tiny
- translatelocally-models.en-et-tiny
- translatelocally-models.en-fr-tiny
- translatelocally-models.en-pl-tiny
- translatelocally-models.es-en-tiny
- translatelocally-models.et-en-tiny
- translatelocally-models.fr-en-tiny
- translatelocally-models.nb-en-tiny
- translatelocally-models.nn-en-tiny
- translatelocally-models.pl-en-tiny
```
$ echo "Ta meg baklengs inn i fuglekassa!" | results/translatelocally/bin/translateLocally -m nb-en-tiny
Take me backwards into the bird box!
```
Seems pretty decent
