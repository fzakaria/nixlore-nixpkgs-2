From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Wed, 24 Nov 2021 05:01:44 +0000
Message-ID: <147075.c977534942@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-977534942
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `nix-shell -E 'with import <nixpkgs> {}; callPackage ./pkgs/games/steam/runtime.nix {}'` to try and debug, but all of the phases seem to complete successfully... I don't understand how to figure out why it's not working.
