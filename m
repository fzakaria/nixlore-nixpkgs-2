From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 09:32:58 +0000
Message-ID: <255009.rc1325674299@nixpkgs.nixlore.dev>
In-Reply-To: <255009.patch.3ffce56f46a4@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.patch.3ffce56f46a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325674299
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn-hash.nix b/pkgs/servers/mastodon/yarn-hash.nix
> @@ -0,0 +1 @@
> +"sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA="

When I rerun the update script, it actually writes here :+1:
It comes up with `1q2wy0l04796p3h4d3j11ciyxrjadj6vw61ig0fsapcadgyyaykv` though, without the `sha256` prefix.
