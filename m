From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Wed, 29 Jun 2022 19:06:47 +0000
Message-ID: <179314.c1170383501@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1170383501
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixpkgs-review pr 179314
...
error: attribute 'runCommandNoCCLocal' missing

       at /Users/sikmir/.cache/nixpkgs-review/pr-179314/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:552:7:

          551|     }:
          552|       pkgs.runCommandNoCCLocal name
             |       ^
          553|         {
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-darwin eval --json --impure --expr (import /nix/store/km4j1bzfkqsq7s6pj07gvvbg8vjak7cm-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpddhcmn2a; }) failed to run, /tmp/tmpddhcmn2a was stored inspection
https://github.com/NixOS/nixpkgs/pull/179314 failed to build
```
