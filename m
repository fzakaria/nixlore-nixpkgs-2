From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcft: 3.1.4 -> 3.1.5
Date: Sat, 24 Sep 2022 12:29:25 +0000
Message-ID: <192731.c1256957863@nixpkgs.nixlore.dev>
In-Reply-To: <192731@nixpkgs.nixlore.dev>
References: <192731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192731#issuecomment-1256957863
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It appears that HarfBuzz <= 5.1 calculated glyph advance widths
> incorrectly for bitmap fonts, when bitmap font scaling has been
> enabled (`pixelsizefixupfactor` has been set in FontConfig).
>
> fcft-3.1.3 compensated for this when calculating the glyphs’  advance
> widths.
>
> HarfBuzz >= 5.2 changed how it calculates the advance widths,  and
> fcft’s compensation now causes and excessive advance width.
>
> Thus, the patch from fcft-3.1.3 has been reverted.

Maybe we should wait for HarfBuzz 5.2. Asking upstream to confirm.
