From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Thu, 24 Aug 2023 16:36:13 +0000
Message-ID: <245704.c1692039903@nixpkgs.nixlore.dev>
In-Reply-To: <245704@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#issuecomment-1692039903
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since wlroots is such an unstable beast, shouldn't we require explicit versioning? (each expr using wlroots should use wlroots_<ver>)

+1, good idea :)
Doesn't have to be part of this PR but we could consider dropping `wlroots` or moving it to `pkgs/top-level/aliases.nix` (so that it cannot be used in Nixpkgs).
