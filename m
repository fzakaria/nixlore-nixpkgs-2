From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We need a better solution for declarative wifi networks
Date: Wed, 03 Aug 2022 16:15:00 +0000
Message-ID: <185032.c1204173154@nixpkgs.nixlore.dev>
In-Reply-To: <185032@nixpkgs.nixlore.dev>
References: <185032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185032#issuecomment-1204173154
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It kinda seems like this could be relatively easy to accomodate with `iwd`. For the sake of not making it complicated, I think it would be fine to just expect the user to create the `network.psk` files manually as part of their sops-nix setup, and then use the module to place them into the appropriate IWD state directory with proper ownership.

Particularly, I think that `iwd` and `networkd` play a bit better together than having NM in the mix.
