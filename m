From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nixosSystem: Remove deprecated arguments, deprecate pkgs argument, and add errors to specialArgs
Date: Mon, 07 Aug 2023 07:21:25 +0000
Message-ID: <247448.r1564699196@nixpkgs.nixlore.dev>
In-Reply-To: <247448@nixpkgs.nixlore.dev>
References: <247448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448#pullrequestreview-1564699196
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- A bit too aggressive on the stable api.
- Secondarily: don't tolerate error conditions with just a warning.

Also seems like a good idea to finish https://github.com/NixOS/nixpkgs/pull/231940 before triggering deployment tool maintainers to look at their `nixpkgs.*` situation.
