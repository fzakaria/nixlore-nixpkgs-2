From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 6.2.0 -> 6.3.0
Date: Thu, 26 Jan 2023 09:20:45 +0000
Message-ID: <212736.c1404734478@nixpkgs.nixlore.dev>
In-Reply-To: <212736@nixpkgs.nixlore.dev>
References: <212736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212736#issuecomment-1404734478
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/Mic92/nixpkgs/commit/966609236bddfe52dde86675b922f0ab6e203b1c I also add an updateScript but this still relies on having a feature in nix-update first (https://github.com/Mic92/nix-update/pull/137) but also nix-update might break by having two versions in one file.
