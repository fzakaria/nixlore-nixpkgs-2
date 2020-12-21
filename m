From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell geos package doesn't build/marked broken
Date: Mon, 21 Dec 2020 13:12:39 +0000
Message-ID: <107178.c748966624@nixpkgs.nixlore.dev>
In-Reply-To: <107178@nixpkgs.nixlore.dev>
References: <107178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107178#issuecomment-748966624
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaxGabriel Please feel free to send a PR to either nixpkgs or [cabal2nix](https://github.com/NixOS/cabal2nix) fixing this problem.

If you need this fixed ASAP, you can probably just override the `geos_c` argument locally.
