From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 16 Feb 2022 11:08:46 +0000
Message-ID: <160289.c1041374409@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1041374409
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran it with `sudo pkill -9 nix-daemon` (or some such) and it didn't fix my problem either. Also no remote builds here.
*Even a reboot didn't fix it at first.*

After the reboot and failed attempt I tried to `nix-collect-garbage -d && sudo nix-collect-garbage -d`, after which it started working again.
