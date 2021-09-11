From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamwebhelper
Date: Sat, 11 Sep 2021 03:34:52 +0000
Message-ID: <137307.c917330675@nixpkgs.nixlore.dev>
In-Reply-To: <137307@nixpkgs.nixlore.dev>
References: <137307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137307#issuecomment-917330675
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative is building a valid working set `pango libthai harfbuzz`. Short term is seems safer to add rather than remove dependencies here. Longer term stopping or somehow better supporting the pattern of "fixing" various steam games by adding to `fhsenv.nix` needs to be worked through.
