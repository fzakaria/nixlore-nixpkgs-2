From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add label plugin and a font to the initrd
Date: Sun, 21 Feb 2021 15:57:30 +0000
Message-ID: <99011.c782880102@nixpkgs.nixlore.dev>
In-Reply-To: <99011@nixpkgs.nixlore.dev>
References: <99011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99011#issuecomment-782880102
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine with using the label-ft patches in plymouth, however... there is a PR that fixes this and overhauls a lot of plymouth https://github.com/NixOS/nixpkgs/pull/84158. But the issue with it is it aspires to do slightly too much in one PR (mostly the commonFunction pieces breaking things)

I'm planning on fixing up that PR and then subsequently defaulting to the bgrt theme. Flicker free boot is blocked on https://github.com/NixOS/nixpkgs/pull/74842 and that is a long ways to being ready.
