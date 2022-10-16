From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: remove incorrect section about high-level options
Date: Sun, 16 Oct 2022 22:02:24 +0000
Message-ID: <196274.c1280066446@nixpkgs.nixlore.dev>
In-Reply-To: <196274@nixpkgs.nixlore.dev>
References: <196274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196274#issuecomment-1280066446
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's still valuable to have a NixOS focused part of the documentation that shows how to use override and overrideAttrs in NixOS (in overlay, systemPackages, {programs,services}.*.package). It is far from clear at the moment how NixOS, with overlay and override{,Attrs} should work together.

I was thinking of replacing the section with something new. Since replacing the whole section felt bigger than needed for this PR, I've opted for this PR. As a try-out I have written a blogpost instead about this topic: https://bobvanderlinden.me/customizing-packages-in-nix/

I'd like to replace the section with parts from the blogpost. Depending on the amount of actual examples the manual allows. Not sure which way is fitting yet.

That said, this PR is just removing something that is factually incorrect atm. People shouldn't even look at this paragraph 😅 The rest of the paragraphs still hold some value imo.

EDIT: Oh right, another thing that probably needs to happen manual-wide is to replace `packageOverrides` with `overlays`. Related to https://github.com/NixOS/nixpkgs/issues/43266
