From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gogs: fix deprecations for 0.13.0
Date: Thu, 20 Jul 2023 13:17:52 +0000
Message-ID: <243704.r1539247322@nixpkgs.nixlore.dev>
In-Reply-To: <243704@nixpkgs.nixlore.dev>
References: <243704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243704#pullrequestreview-1539247322
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch!
Slipped through #218650

Listed under "Removed" in the release notes: https://github.com/gogs/gogs/releases/tag/v0.13.0)

Just one thing:
Please reword your commit message from
`Fixed gogs.nix for Gogs 0.13.0`
to
`nixos/gogs: fix deprecations for v0.13.0` (or something similar)

See https://github.com/NixOS/nixpkgs/blob/02b780891d4ce4e3132368c3605e93dad9d9a625/CONTRIBUTING.md#submitting-changes

---

PS: Would you like to be added as maintainer of the gogs package in nixpkgs?
