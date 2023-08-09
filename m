From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cataclysm-dda-git: 2022-08-20 -> 2023-08-09-1243
Date: Wed, 09 Aug 2023 22:54:37 +0000
Message-ID: <248163.r1570738513@nixpkgs.nixlore.dev>
In-Reply-To: <248163@nixpkgs.nixlore.dev>
References: <248163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248163#pullrequestreview-1570738513
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This currently sets `VERSION` to `git-2023-08-09-1243-cdda-exp`.

Upstream sets the version string in experimentals to just the short git hash, but we can probably get away with setting `VERSION` directly to `version` ([here](https://github.com/NixOS/nixpkgs/blob/0bde9c606262d80cce97802886dfe89d78c0c813/pkgs/games/cataclysm-dda/git.nix#L31)), without the `git` and `cdda-exp` bits.
