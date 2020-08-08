From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Sat, 08 Aug 2020 17:37:38 +0000
Message-ID: <94345.c670954524@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-670954524
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like [6039f5e](https://github.com/NixOS/nixpkgs/commit/6039f5e44033b3727b2758d73f290d457cfa32d5) ?

Nope. Like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/emulators/mednaffe/default.nix#L21

Add makeWrapper to your buildInputs, and run `wrapProgram $out/bin/chruby-fish --set PATH ${chruby}/bin` in postInstall phase.
