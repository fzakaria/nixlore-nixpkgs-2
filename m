From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Wed, 14 Jul 2021 03:38:23 +0000
Message-ID: <125156.c879560377@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#issuecomment-879560377
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Plasma Mobile is [now doing batched releases](https://www.plasma-mobile.org/info/plasma-mobile-gear-21-05/), this was refactored to work just like KDE Gear.

Plasma Mobile Gear 21.06 was released, but it requires KDE Frameworks 5.82 for some software. As updating KF5 is not a trivial bump, this allows this PR to be reviewed and merged, and upgrading to 21.06 should become much more trivial once KF5.82 is available.

**angelfish** should be moved into Plasma Mobile Gear (with the correct alias) once we handle Plasma Mobile Gear 21.06. (Otherwise it's a version downgrade.)
