From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Mon, 27 Jun 2022 14:05:07 +0000
Message-ID: <179314.c1167396532@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1167396532
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed on x86_64-darwin:
```
error: Function called without required argument "lzma" at /Users/sikmir/.cache/nixpkgs-review/pr-179314-1/nixpkgs/pkgs/development/libraries/avro-c/default.nix:1, did you mean "lima", "czmq" or "emma"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-darwin eval --json --impure --expr (import /nix/store/jn2xxym306g4ypz21x9l6pk8qsx39bbz-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpf0ht0c8x; }) failed to run, /tmp/tmpf0ht0c8x was stored inspection
https://github.com/NixOS/nixpkgs/pull/179314 failed to build
```
