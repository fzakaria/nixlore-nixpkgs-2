From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 10:47:47 +0000
Message-ID: <255009.rc1325765712@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1325674299@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1325674299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325765712
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn-hash.nix b/pkgs/servers/mastodon/yarn-hash.nix
> @@ -0,0 +1 @@
> +"sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA="

OK, so I ran `nix flake update --commit-lock-file` which *did* update the [flake.lock](https://gitlab.com/tootcat/nixos-config/-/blob/3ee2d4510db0bc1d9a866e506584493d8914c454/flake.lock) but when running the update script I'm still seeing behavior *without* the generation of `yarn-hash.nix`, like the `mastodon.updateScript` in use is from a different rev 🤔
