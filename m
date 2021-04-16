From: "magthe" <magthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Fri, 16 Apr 2021 13:57:04 +0000
Message-ID: <118481.c821195861@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-821195861
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any instructions on how to fix it on a local install?

My `nix-env --upgrade` is still erroring out with 

```
error: attribute 'unsafeDiscardStringContext' missing, at /nix/store/swryhbsm4cfwfr61g67gmladvigmpw68-nixpkgs-src/lib/strings.nix:730:5
(use '--show-trace' to show detailed location information)
```
