From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Sun, 28 Aug 2022 22:04:20 +0000
Message-ID: <160289.c1229563206@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1229563206
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit this issue a few times in the past week. It's always the first package that is attempted to be copied from cache.nixos.org, which for me is `/nix/store/8pil82i9qfww8l752158kqsa8dc2fzfl-python3.9-pyyaml-6.0`. Haven't found any more info on it yet. host os: `Darwin 21.5.0, macOS 10.16`, `nix-env (Nix) 2.10.3`
