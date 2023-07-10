From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: revert "move headers out to "dev" output, mans to "man""
Date: Mon, 10 Jul 2023 12:13:23 +0000
Message-ID: <242635.r1521944799@nixpkgs.nixlore.dev>
In-Reply-To: <242635@nixpkgs.nixlore.dev>
References: <242635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242635#pullrequestreview-1521944799
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes building bumped `easyrpg-player` with `fluidsynth` for me.

I think this should also be backported to staging-23.05: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/audio/fluidsynth/default.nix#L17

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
