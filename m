From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sun, 06 Jun 2021 18:24:00 +0000
Message-ID: <125600.c855440724@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855440724
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and removes issues where the .desktop file just doesn't start it at all

Could this be fixed by [this commit](https://github.com/NixOS/nixpkgs/pull/125600/commits/c9efa4fd7c5582a35da0acd392402dd2b5cadafc)? It stops baking a full store path in the desktop files.

I've never seen anbox not starting from a desktop file... But I have not used it before working on this PR.
