From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Mon, 01 Aug 2022 17:29:21 +0000
Message-ID: <183941.c1201501496@nixpkgs.nixlore.dev>
In-Reply-To: <183941@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#issuecomment-1201501496
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a nit, but we should also probably use a consistent commit naming scheme -- make-initrd-ng versus makeInitrdNG.

We want to avoid confusion between the Nix function `makeInitrdNG` (which creates a derivation that calls the tool, and is named after the old `makeInitrd`), and the tool itself. So its all-packages.nix attribute got the name `makeInitrdNGTool`.
