From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides.nix: add gtk-sys (gtk3)
Date: Sun, 15 Jan 2023 23:49:27 +0000
Message-ID: <190610.c1383288492@nixpkgs.nixlore.dev>
In-Reply-To: <190610@nixpkgs.nixlore.dev>
References: <190610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190610#issuecomment-1383288492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Also, would you mind sticking to at most one commit per crate? The commits are a bit noisy to read through when they go back and redo earlier commits. Thanks!)

I think this is fallout from an earlier rebase I did wrong.  Sorry about that.

> Many PRs is fine — it's just the commit structure I was talking about.

I would like to split out `default-crate-overrides.nix` into separate files, so the `default-crate-overrides.nix` becomes just (roughly) `mapAttrs callPackage (builtins.readDir ./)`.  Sort of like we keep talking about doing to `all-packages.nix`.
