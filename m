From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Sun, 01 Oct 2023 17:47:33 +0000
Message-ID: <257458.c1742151224@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1742151224
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It just seems fragile, and the way the meaning and interpretation of the option changes contextually based on how `pkgs` is passed is awkward.

This was already the case before, in fact that's the entire rationale for this PR.
