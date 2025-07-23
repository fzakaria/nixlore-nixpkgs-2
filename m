From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 23 Jul 2025 20:24:34 +0000
Message-ID: <160289.c3110047950@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-3110047950
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this because I ctrl-z suspended a `home-manager switch --flake .` for about an hour, then tried resuming and it would persistently get stuck at the last package it was processing (even if I aborted and tried again). It kept getting stuck until I rebooted. I suspect killing a rogue process might have helped too, but I didn't check for it first.
