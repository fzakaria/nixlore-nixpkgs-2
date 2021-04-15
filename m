From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Thu, 15 Apr 2021 12:49:52 +0000
Message-ID: <118481.c820396440@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-820396440
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to reopen this and pin it, as it may affect a lot of people and break their install.

The fix was never release to unstable because hydra is broken on unstable. And a lot of people run unstable locally on their dev env.
