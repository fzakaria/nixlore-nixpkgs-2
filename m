From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Fightcade
Date: Sun, 03 Nov 2024 16:12:51 +0000
Message-ID: <253698.c2453481472@nixpkgs.nixlore.dev>
In-Reply-To: <253698@nixpkgs.nixlore.dev>
References: <253698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253698#issuecomment-2453481472
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my cursory overview, unfortunately I don't think packaging Fightcade is even technically feasible — the upstream tarball does not have a stable, versioned download link as `https://web.fightcade.com/download/Fightcade-linux-latest.tar.gz` always returns the latest version, and so the hash would mismatch every time upstream pushes an update. Using a pinned Flatpak version *might* work also but I don't think Nixpkgs currently has a mechanism for unpacking Flatpaks either...
