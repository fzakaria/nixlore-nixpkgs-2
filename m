From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "minecraft-launcher: 2.2.1441 -> 2.2.741"
Date: Mon, 26 Apr 2021 20:38:57 +0000
Message-ID: <120779.c827131852@nixpkgs.nixlore.dev>
In-Reply-To: <120779@nixpkgs.nixlore.dev>
References: <120779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120779#issuecomment-827131852
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120779` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minecraft

Human notes: Actual game launches fine too on a somewhat modded `1.16.5`, however the launcher segfaults once the game is closed. (probably not introduced in this PR though and doesn't matter)
