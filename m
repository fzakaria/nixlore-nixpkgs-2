From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sat, 29 Jul 2023 16:36:56 +0000
Message-ID: <225503.c1656785589@nixpkgs.nixlore.dev>
In-Reply-To: <225503@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#issuecomment-1656785589
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final question: this PR removes `texlive.bin.latexindent` (and `texlive.bin.texlinks`, but nobody should ever use that). Do I need to flag this in the 23.11 release notes? Or provide a `texlive.bin.latexindent = lib.last texlive.latexindent.pkgs;` for backward compatibility?
