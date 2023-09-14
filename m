From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 10:36:01 +0000
Message-ID: <255009.rc1325753304@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1325674299@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1325674299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325753304
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn-hash.nix b/pkgs/servers/mastodon/yarn-hash.nix
> @@ -0,0 +1 @@
> +"sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA="

Are you sure you also use the latest revision? Your [flake.lock](https://gitlab.com/tootcat/nixos-config/-/blob/79890506fb038a7727d6b9e4e2538314ab096411/flake.lock) doesn't point to the current commit. You might need to run `nix flake update --commit-lock-file` first.
