From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sponsorblock.nix in mpvScripts has a typo
Date: Sun, 31 Dec 2023 11:44:23 +0000
Message-ID: <96041.c1872928625@nixpkgs.nixlore.dev>
In-Reply-To: <96041@nixpkgs.nixlore.dev>
References: <96041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96041#issuecomment-1872928625
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@valconius The issue had nothing to do with a difference in `pname` : the convention in use (at least in `mpvScripts`) is to match the name of the upstream repo, hence why it's not all dashes or underscores (and some don't have a prefix at all)

I believe @pacien comment was correct, as I couldn't find a point where `mpvScripts.sponsorblock` would fail to build, skimming the relevent history:
you simply tried to use it in a NixOS version where it wasn't available yet.

Please do reopen the issue (or open a new one) if it is still broken for you, and include the entire output of `nix-build` (or `nixos-rebuild`)
