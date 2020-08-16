From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 16 Aug 2020 15:10:13 +0000
Message-ID: <93654.c674538291@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-674538291
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries ^^

Everything works now when `system.stateVersion = "20.09"`

We still have issues for when `stateVersion` is less than 20.09:

- we need to add the `jellyfin_10_5` package to `all-packages.nix`
- the `jellyfin_10_5` package needs to be version 10.5.x, currently it is 10.6.1 ^^

Also, could you put the jellyfin_10_5 package into `pkgs/servers/jellyfin/10.5.x.nix` instead of `pkgs/servers/jellyfin_10_5/default.nix`? I think this would be more in line with the rest of nixpkgs.

Sorry that the review is in such a back and forth manner...
