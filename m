From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Wed, 07 Apr 2021 17:22:23 +0000
Message-ID: <118743.c815088145@nixpkgs.nixlore.dev>
In-Reply-To: <118743@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#issuecomment-815088145
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I just noticed that the man pages are lost when combining LaTeXML, that's not ideal. This seems to be a `texlive.combine` issue, though, I don't think I can fix it from here.
