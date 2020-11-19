From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 19 Nov 2020 16:07:51 +0000
Message-ID: <103501.c730476187@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-730476187
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Yeah, we've never found a sane way to flip the `strictDeps` switch without breaking the world. This PR to me says "fine, but *new* functionality should be strictDeps-style". I think this is a rather clever way to "nudge not shove" the ecosystem in the right direction --- nothing will be broken, per se, but the incentive to switch will compound over time.

I like it a lot!
