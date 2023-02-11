From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-your-shell: init at 1.0.1
Date: Sat, 11 Feb 2023 19:47:23 +0000
Message-ID: <215733.c1426863128@nixpkgs.nixlore.dev>
In-Reply-To: <215733@nixpkgs.nixlore.dev>
References: <215733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215733#issuecomment-1426863128
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried again but `nix-update-script` still doesn't correctly update `cargoSha256` (it just uses the same hash as the source, which fails at build-time). I got the version format updated though and fixed the update script to work correctly with the new format.
