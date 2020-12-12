From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libhandy_1: init at 1.0.2 (backport)
Date: Sat, 12 Dec 2020 20:40:23 +0000
Message-ID: <106680.c743843253@nixpkgs.nixlore.dev>
In-Reply-To: <106680@nixpkgs.nixlore.dev>
References: <106680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106680#issuecomment-743843253
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer All cherry picked commits are from `master` with `git cherry-pick -x <rev>`.

The only change I introduced was to point `libhandy` to `libhandy_0` as you suggested above.
This avoids having to patch every package that depends on it since most packages are not compatible with `libhandy` 1.x.

If you are referring to `libhandy_1` not currently existing in `master`, https://github.com/NixOS/nixpkgs/pull/100120/commits/7454e95dcc9d3da0c33e1a22e7286a5b349b4b5f part of https://github.com/NixOS/nixpkgs/pull/100120 should address that once it gets merged.

If this is too confusing, I'm happy to make an independent pull request to add `libhandy_1` to `master` and cherry pick it here. Would then also remove it from https://github.com/NixOS/nixpkgs/pull/100120
