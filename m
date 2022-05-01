From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 22:36:51 +0000
Message-ID: <161788.c1114354110@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114354110
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When choosing "no desktop", there are still many desktop system related things in the config like sound, printing, network-manager (?). Also auto-login is added when enabled, but it does nothing, but that should be expected.

Fixing that should be as easy as throwing it behind an `if` statement. As for networking, should we have network-manager be a default for No Desktop? With it installed users could use `nmtui` to set up wifi and such
