From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble-overlay is broken in 22.05 and nixos-unstable
Date: Wed, 06 Jul 2022 19:23:48 +0000
Message-ID: <180329.c1176591561@nixpkgs.nixlore.dev>
In-Reply-To: <180329@nixpkgs.nixlore.dev>
References: <180329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180329#issuecomment-1176591561
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken with https://github.com/NixOS/nixpkgs/pull/161663, which updated mumble to version 1.4, which renamed the library that mumble_overlay depended on from `libmumble.so` to `libmumbleoverlay.so`. So we need to update this in the Nix expression as well
