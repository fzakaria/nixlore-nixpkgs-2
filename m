From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sat, 17 Jun 2023 18:25:21 +0000
Message-ID: <211672.c1595825219@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1595825219
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it does seem from [this discussion](https://www.tug.org/pipermail/xetex/2022-July/028065.html) that XeTex does not support variable fonts, and has basically been undeveloped font-support-wise for several years. There is this [overleaf article](https://www.overleaf.com/learn/latex/Articles/An_overview_of_technologies_supporting_the_use_of_colour_emoji_fonts_in_LaTeX) mentioned. which says "XeTeX cannot load raster-based OpenType colour fonts" but that LuaHBTeX can. Also it seems LuaHBTeX is more actively developed. Furthermore [this SO answer](https://tex.stackexchange.com/questions/355104/tex-luatex-xetex-fontspec-support-for-opentype-variable-fonts) says variable fonts should work in LuaTeX. So maybe try LuaTeX?
