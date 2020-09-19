From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/nix.gc: Add optional randomized delay
Date: Sat, 19 Sep 2020 20:40:02 +0000
Message-ID: <98192.c695353974@nixpkgs.nixlore.dev>
In-Reply-To: <98192@nixpkgs.nixlore.dev>
References: <98192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98192#issuecomment-695353974
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a benefit in the added option - If a user wants to configure this detail for their system, they can always set `systemd.timers.nix-gc.timerConfig.RandomizedDelaySec` by themselves.
