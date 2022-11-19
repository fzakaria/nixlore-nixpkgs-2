From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 14:27:42 +0000
Message-ID: <201734.c1320897164@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320897164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this `//` is involved.

https://github.com/NixOS/nixpkgs/blob/bc5e0b3dae45d858980cead0cb657a38d1be5e22/lib/customisation.nix#L85-L90
