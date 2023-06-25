From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant get pcloud appimage to work on nixos neighter from the package or the app image itself. Help!
Date: Sun, 25 Jun 2023 22:06:32 +0000
Message-ID: <239661.c1606283570@nixpkgs.nixlore.dev>
In-Reply-To: <239661@nixpkgs.nixlore.dev>
References: <239661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239661#issuecomment-1606283570
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: all of these workaround are ugly hacks depending on an EOL nixpkgs release, but it's the best we have until someone figures out the patchelf issue.

Oh, hmm, I didn't try this with home-manager, and that module you linked to was meant for non-flake NixOS systems.

If you use flakes though, you can solve it by having a 22.11 nixpkgs input and doing mostly the same. I adapted your flake here: https://gist.github.com/R-VdP/7da32fb0ae0f9ddb6b8f5b199d1996a7

I didn't test it though, so possible that you need to fix some minor things, but it should show you the idea.
