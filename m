From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade: run when shutting down
Date: Wed, 09 Mar 2022 19:18:42 +0000
Message-ID: <102745.c1063271645@nixpkgs.nixlore.dev>
In-Reply-To: <102745@nixpkgs.nixlore.dev>
References: <102745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102745#issuecomment-1063271645
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar's idea about `Persistent` is solving a different problem from the original request (catching up after time powered off, vs running on shutdown) and seems worthwhile too.

+1 for adding a run on shutdown option to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-gc.nix in the same change.
