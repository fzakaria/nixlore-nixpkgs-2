From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Wed, 14 Jul 2021 22:41:03 +0000
Message-ID: <121345.c880256425@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#issuecomment-880256425
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this last force-push:

 - Rebased on top of current #125156 (plasma mobile gear 21.05).
 - Removed `plasma-phone-settings` as it was largely cruft and unneeded. Instead we get an (internal) malleable option set for kdeglobals/kwinrc.
