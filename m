From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape doesn't use NixOS Latex environment
Date: Thu, 03 Aug 2023 10:39:14 +0000
Message-ID: <246184.c1663750546@nixpkgs.nixlore.dev>
In-Reply-To: <246184@nixpkgs.nixlore.dev>
References: <246184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246184#issuecomment-1663750546
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was I also installed `texmacs` which was adding its own version of `pdflatex` to `PATH`. Maybe the package should be forced to use the latex environment declared by `NixOS` config.
