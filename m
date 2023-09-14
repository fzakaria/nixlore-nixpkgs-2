From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 12:10:33 +0000
Message-ID: <255009.rc1325853218@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1325674299@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1325674299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325853218
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn-hash.nix b/pkgs/servers/mastodon/yarn-hash.nix
> @@ -0,0 +1 @@
> +"sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA="

> Ah, now I see it. Your `update.sh` uses `nix-shell` in the shebang, which uses the channel mechanism to aquire Nixpkgs. That is the "old" way of doing things and runs completely in parallel to flakes.

Oh! TIL ❤️ Do you know offhand where I should be looking to learn how to change the `update.sh` to use flakes correctly? (fwiw I inherited this code 🤷🏼)
