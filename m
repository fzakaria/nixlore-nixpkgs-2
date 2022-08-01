From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Mon, 01 Aug 2022 17:32:05 +0000
Message-ID: <183941.c1201504428@nixpkgs.nixlore.dev>
In-Reply-To: <183941@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#issuecomment-1201504428
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We want to avoid confusion between the Nix function `makeInitrdNG` (which creates a derivation that calls the tool, and is named after the old `makeInitrd`), and the tool itself. So its all-packages.nix attribute got the name `makeInitrdNGTool`.

That's what I thought, but the strip commit *does* modify both -- but I do understand why it uses that name in its commit message now -- the optional stripping isn't an exclusive internal detail of the tool like Goblin versus `patchelf` is. At least, that's how it makes sense to me.
