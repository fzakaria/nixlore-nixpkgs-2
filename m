From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 22:13:41 +0000
Message-ID: <252012.rc1308010273@nixpkgs.nixlore.dev>
In-Reply-To: <252012.rc1307931017@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.rc1307931017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308010273
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -7,6 +7,7 @@
>  , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash

I believe this is solved now, `upmendex --help` works without a scheme apparently. I couldn't run the test proper because thanks to this PR, I either recompile asymptote, or both cores, neither of which is that great on this machine.
