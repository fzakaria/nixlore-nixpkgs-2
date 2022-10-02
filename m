From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flutter: 3.0.4 -> 3.3.3, flutter.dart: 2.17.5 -> 2.18.2, add a flutter2 package for "legacy" dependents
Date: Sun, 02 Oct 2022 18:18:52 +0000
Message-ID: <189338.c1264703454@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338#issuecomment-1264703454
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty of refactoring flutter/default.nix a bit to make it simpler to update.I added a package flutter2 to build the two broken dependents, firmware-updater and fluffychat, which works great. I tested that both of those applications run on my nixos machine. `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` reports no errors.
