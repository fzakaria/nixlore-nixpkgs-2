From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gupnp, gupnp_1_6: fix compilation
Date: Thu, 03 Aug 2023 11:37:30 +0000
Message-ID: <246931.c1663825587@nixpkgs.nixlore.dev>
In-Reply-To: <246931@nixpkgs.nixlore.dev>
References: <246931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246931#issuecomment-1663825587
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream was quick to backport the fix ❤️, so i updated the PR to `fetchpatch` it instead of including the patch inline.

i somehow didn't notice that `gupnp_1_6` was also broken. ~~i can push a commit to this PR to update to 1.6.5 in a bit here.~~ pushed a commit to fix that: it's a dead simple upgrade.
