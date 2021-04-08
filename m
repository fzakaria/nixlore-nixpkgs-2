From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Thu, 08 Apr 2021 12:48:42 +0000
Message-ID: <118743.r631153088@nixpkgs.nixlore.dev>
In-Reply-To: <118743@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#pullrequestreview-631153088
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I discover that I shouldn't have "started" a review! Sorry about that. I have changed the code so that the outputs `LaTeXML(.out)` and `LaTeXML.tex` are LaTeX packages, no need for the `texStyles` attribute.
