From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.15 -> 3.9.16; python310: 3.10.8 -> 3.10.9
Date: Mon, 12 Dec 2022 09:35:59 +0000
Message-ID: <204902.c1346166298@nixpkgs.nixlore.dev>
In-Reply-To: <204902@nixpkgs.nixlore.dev>
References: <204902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204902#issuecomment-1346166298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh well, python 3.10 is a stdenv rebuild for ~~`*-darwin`~~ all platforms built on Hydra, so we can't change it very fast.  So we revert its bump for now to unblock other fixes, or do you have some better patch/suggestion that will keep CVEs fixed?
