From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 20:39:45 +0000
Message-ID: <241741.c1627485159@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1627485159
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not too happy about another `buildXYZ` when it causes more pain in the long run (see `rustPlatform`) with respect to many subsystems of Nixpkgs (cross-compilation, etc.), I would rather see this implementation at least use more properly hooks so it's possible to do `buildZigPackage` with `mkDerivation` just by using hooks.

+1 for this!
But, how precisely it would be made? Something like we do with cmake or meson?
