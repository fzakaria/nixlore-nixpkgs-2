From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-unwrapped: rename wlroots_0_16 argument to wlroots
Date: Mon, 12 Jun 2023 22:56:19 +0000
Message-ID: <237044.r1475928032@nixpkgs.nixlore.dev>
In-Reply-To: <237044@nixpkgs.nixlore.dev>
References: <237044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237044#pullrequestreview-1475928032
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not entirely convinced on inheriting the "config/override flags" (would be better if we already had a proper mechanism for package configuration flags in Nixpkgs) but I don't really mind so feel free to merge if it helps for your / the home-manager use-case ;)
(But those arguments aren't guaranteed to remain stable so relying on them is a bit dangerous - we try to avoid even such (internal) "breaking" changes to the Sway package though.)

It's a bit unfortunate that we loose the `assert` but it should be fine.
