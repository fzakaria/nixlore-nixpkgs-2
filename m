From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Sat, 22 May 2021 23:44:02 +0000
Message-ID: <124076.c846477094@nixpkgs.nixlore.dev>
In-Reply-To: <124076@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#issuecomment-846477094
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I can confirm that this fixes the date bug and the resolution bug (at least on my machine).

d64034d5e79cf454a995d3270931d02c67287e0b and f9e461833f1dc4af94ec4fc6f83e70f6d2844f89 cancel each other out, so you might want to rebase them out.

For the record, [here's a list](https://en.wikipedia.org/wiki/VESA_BIOS_Extensions#Other_commonly_available_graphics_modes) of common VBE video modes.
