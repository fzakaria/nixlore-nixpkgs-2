From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 3.0.0 -> 3.0.1 and rename it to openethereum
Date: Sat, 01 Aug 2020 07:50:31 +0000
Message-ID: <94413.r459562113@nixpkgs.nixlore.dev>
In-Reply-To: <94413@nixpkgs.nixlore.dev>
References: <94413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94413#pullrequestreview-459562113
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To avoid users getting errors when updating Nixpkgs, you should always add an alias with the old name.
Add a definition in `pkgs/top-level/aliases.nix` with a date in a comment, please.
