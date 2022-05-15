From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OsAbort in Xorg with nvidia driver and hybrid graphics (21.11)
Date: Sun, 15 May 2022 12:39:49 +0000
Message-ID: <172791.c1126930741@nixpkgs.nixlore.dev>
In-Reply-To: <172791@nixpkgs.nixlore.dev>
References: <172791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172791#issuecomment-1126930741
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by removing my unused channels (cheers @K900):

k: You have like
k: Way too many channels
k: Are you sure you're not mixing ABIs somehow?
d: i only use the others to grab the occasional application, e.g. discord from nixos-unstable. i can try removing everything except nixos and home-manager…
k: That would be the first place I'd look
k: Usually when X crashes like that, it's an ABI mismatch thing
d: thanks, that worked (and i even kept nixos-hardware)! but how can channels that aren’t referenced in configuration.nix affect the build?
k: They probably got dragged in somehow
