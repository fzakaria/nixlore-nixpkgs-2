From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators.toGitINI: escape string values in configuration
Date: Mon, 21 Aug 2023 11:19:33 +0000
Message-ID: <250220.rc1299975261@nixpkgs.nixlore.dev>
In-Reply-To: <250220.rc1299884071@nixpkgs.nixlore.dev>
References: <250220@nixpkgs.nixlore.dev> <250220.rc1299884071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250220#discussion_r1299975261
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix

This was done on purpose to match the `git config --set` format: https://github.com/nix-community/home-manager/commit/9a1feb5b109e8c2919c92d9e0e58e9e62b106343.
Do you think it would be better to break with that?
