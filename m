From: "ovlach" <ovlach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Fri, 11 Aug 2023 08:11:00 +0000
Message-ID: <206495.c1674364131@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1674364131
X-GitHub-Login: ovlach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeremiahSecrist  Don't known if this case, but OrcaSlicer (fork of Bambu studo) give segv after i try edit filament (before edit dialog shows)... I trace-it and this patch "fixed it" -- https://github.com/ovlach/nix-orca-slicer/blob/main/0001-segv-patches.patch. I don't have time to deeply analyze it, so I've only commented lines....
