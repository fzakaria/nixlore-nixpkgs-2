From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server for GHC 9.0.x compiled without hls-tactics-plugin
Date: Wed, 15 Jun 2022 17:58:37 +0000
Message-ID: <177759.c1156770301@nixpkgs.nixlore.dev>
In-Reply-To: <177759@nixpkgs.nixlore.dev>
References: <177759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177759#issuecomment-1156770301
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird I thought I enabled it but apparently something is more intricate than I thought.

Here is the point were we set the flag: https://github.com/NixOS/nixpkgs/blob/b1957596ff1c7aa8c55c4512b7ad1c9672502e8e/pkgs/development/haskell-modules/configuration-common.nix#L1564

And here we see the flag in the log, but it doesn‘t seem to have an effect. Notably hls-tactics-plugin is not listed as a dependency.
https://hydra.nixos.org/log/lpf7c673hrq9pq9fsg7m4239hflgn4f7-haskell-language-server-1.7.0.0.drv

More investigation is required.
