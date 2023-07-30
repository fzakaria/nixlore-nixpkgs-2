From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape doesn't use NixOS Latex environment
Date: Sun, 30 Jul 2023 18:20:48 +0000
Message-ID: <246184.c1657235686@nixpkgs.nixlore.dev>
In-Reply-To: <246184@nixpkgs.nixlore.dev>
References: <246184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246184#issuecomment-1657235686
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inkscape jus runs `pdflatex` from PATH, which in your case does not appear to be from the nixpkgs texlive. The nixpkgs binaries have `nixos.org` in their banner:
> ```
> $ pdflatex
> This is pdfTeX, Version 3.141592653-2.6-1.40.24 (TeX Live 2022/nixos.org) (preloaded format=pdftex)
> ```
> 
> Your version is also 18 years old. Do you use any other package managers? What does your `PATH` look like?

I'm actually using nixos unstable. When I run `pdflatex`from terminal it has the correct banner
