From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Tue, 28 Jun 2022 21:52:50 +0000
Message-ID: <179314.c1169317475@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1169317475
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to build on x86_64-darwin:
```
$ nixpkgs-review pr 179314
...
error: Function called without required argument "dateutil" at /Users/sikmir/.cache/nixpkgs-review/pr-179314/nixpkgs/pkgs/development/python-modules/mkdocs-macros/default.nix:9, did you mean "dateutils"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-darwin eval --json --impure --expr (import /nix/store/km4j1bzfkqsq7s6pj07gvvbg8vjak7cm-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpj2y18o66; }) failed to run, /tmp/tmpj2y18o66 was stored inspection
https://github.com/NixOS/nixpkgs/pull/179314 failed to build
```
