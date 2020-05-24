From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow-haskell dependencies.
Date: Sun, 24 May 2020 02:00:27 +0000
Message-ID: <88604.c633165643@nixpkgs.nixlore.dev>
In-Reply-To: <88604@nixpkgs.nixlore.dev>
References: <88604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88604#issuecomment-633165643
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, it looks like `tensorflow-mnist` is still marked broken in `hackage-packages.nix`, even though it is not in the list of `broken-packages` in `configuration-hackage2nix.yaml`.

I'm not sure why this would be the case.  Maybe you can try running `cabal2nix` on the commandline and seeing if you can figure out why it would be generated with `broken = true`.

If you can't figure it out, we can ask peti.
