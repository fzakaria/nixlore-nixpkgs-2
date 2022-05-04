From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 3.5.1 -> 3.5.2
Date: Wed, 04 May 2022 00:27:58 +0000
Message-ID: <171463.r961230984@nixpkgs.nixlore.dev>
In-Reply-To: <171463@nixpkgs.nixlore.dev>
References: <171463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171463#pullrequestreview-961230984
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! You will also need to invalidate the hash for `yarnOfflineCache` in default.nix. The updateScript is incomplete currently...

Edit: I guess this is what is causing the current build failure.
