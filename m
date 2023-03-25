From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Sat, 25 Mar 2023 21:00:37 +0000
Message-ID: <222851.c1483920968@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1483920968
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It wouldn't actually, that's the exciting part of the recent patch that was merged. The intended `texlive.combined.scheme-full.tex` (or `.texmf`) is its own derivation, and it only builds `ls-R`, which is cheap. It's just that right now `.texmf` is not exposed, but my plan is to make it visible. I'll get there eventually. Modernising `texlive` is quite the mountain to climb.

nix can't build only a single output of a derivation, but it's possible to expose texmf as a passthru-attribute (which for the consumer looks like outputs anyway).

Great! I can't wait :]
