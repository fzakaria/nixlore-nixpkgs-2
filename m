From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS failing to build on x86_64-linux
Date: Sun, 23 Aug 2020 18:15:15 +0000
Message-ID: <95931.c678806746@nixpkgs.nixlore.dev>
In-Reply-To: <95931@nixpkgs.nixlore.dev>
References: <95931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95931#issuecomment-678806746
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Also wanted to share, when I try building `haskell.compiler.ghcjs.overrideAttrs (old: { meta = {}; })` (to circumvent the broken and platforms config), `nix-build` simply outputs nothing and hangs. Not sure how to debug this; any help would be appreciated.~~

EDIT: Please ignore this comment, I left it running for a while and it eventually started building. I can now debug it.
