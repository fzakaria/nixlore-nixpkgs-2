From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] texlive: add new tlpdb parser [WIP]
Date: Mon, 31 May 2021 17:20:00 +0000
Message-ID: <121511.c851605838@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511#issuecomment-851605838
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I believe this is converging to something usable. Using [json-formats.txt](https://www.tug.org/texlive/devsrc/Master/tlpkg/doc/json-formats.txt) (so the same as `tlmgr dump-tlpdb --json`) seems like a sensible replacement for the adhoc `pkgs.nix`. I have used the metadata to speed up the handling of the hyphenation patterns.

But maybe the PR was not a good place to start – what is the best way to propose ideas for texlive?
