From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkd: add networkd-global useDHCP option
Date: Sat, 08 Jul 2023 16:59:02 +0000
Message-ID: <242158.c1627423444@nixpkgs.nixlore.dev>
In-Reply-To: <242158@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158#issuecomment-1627423444
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I'm a bit confused. Why not just set `networking.useDHCP = true;` and be done with it?

1) I can :purple_heart: 
2) I occasionally play with weird network setups, my machines have a variable amount of ethernet adapters and NetworkManager is great with all of that.
3) It's good practice for holding lots of complex system details.
