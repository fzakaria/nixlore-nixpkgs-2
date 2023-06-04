From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: cereal-1.3.0: 2 advisories [9.8]
Date: Sun, 04 Jun 2023 09:39:43 +0000
Message-ID: <90735.c1575491112@nixpkgs.nixlore.dev>
In-Reply-To: <90735@nixpkgs.nixlore.dev>
References: <90735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90735#issuecomment-1575491112
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate, I agree that we should mark it with `knownVulnerabilities`.

Is there a way to mark the usage of a derivation as save? I'm not sure when/if I have time to look into how prusa-slicer is using the lib, but hopefully it's only used internally.

It looks like https://github.com/NixOS/nixpkgs/blob/4792ee0b1ae54bfff7b6f9876f0c048596b33df6/pkgs/applications/window-managers/cardboard/default.nix#L31-L35 uses `cereal` but not via its derivation. cc @AndersonTorres
