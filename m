From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 27 Jun 2023 14:56:50 +0000
Message-ID: <236278.c1609675942@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1609675942
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know the differences between `bundlerEnv` and `bundlerApp`. `bundlerApp` only exposes commands like `ronin`, so basically it is not possible to use `ronin` or `ronin/code/asm` as a library. `require 'ronin/code/asm'` should fail.

So what was all I did? I somewhat installed `ronin` by a command `gem install ronin`, not `nix-shell`. and I didn't remove it. even `--pure`option cannot clean up local gems.
