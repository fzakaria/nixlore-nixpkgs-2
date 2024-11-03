From: "PointerDilemma" <PointerDilemma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 03 Nov 2024 13:46:04 +0000
Message-ID: <216245.c2453433784@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2453433784
X-GitHub-Login: PointerDilemma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan thanks, fixed.

From my point of view it is quite desirable to have this packaged. 

However, I think some sort of disclaimer that this is experimental software and not a secure login method would be appropriate. That is missing on the howdy repo as well as on the archwiki, if you ask me. Mainly because howdy is not mature, this targets the `beta` branch and because I think the pam module is currently not implemented well. (For example problems with unwanted unlocks when the authentication client spawns child processes: https://github.com/boltgolt/howdy/issues/969)
