From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Fri, 09 Oct 2020 16:46:48 +0000
Message-ID: <100086.c706287975@nixpkgs.nixlore.dev>
In-Reply-To: <100086@nixpkgs.nixlore.dev>
References: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086#issuecomment-706287975
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the solution by @Mathnerd314 is the correct one, you need to have the fonts installed to locate them by name instead of a path. So adding `"${texlive.combined.scheme-full}/share/texmf/fonts"` or `lmodern` to `fonts.fonts` should do the trick.
