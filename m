From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Mon, 18 Jan 2021 09:19:07 +0000
Message-ID: <105560.c762108602@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-762108602
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I also had some cases where iwd could not reconnect that went away after switching back to wpa_supplicant. I have not tried to change RoamThreshold, DisableRoamingScan or BandModifier5Ghz, but I also don't know what values I would choose there.
