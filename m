From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Mon, 15 Jan 2024 19:29:38 +0000
Message-ID: <222851.c1892680183@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1892680183
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized that `pkgs.texliveConTeXt` exists. Is this ConTeXt LMTX, or something else?

Yes and no. Since TeX Live 2023 (which will presumably enter Nixpkgs in a week or two), ConTeXt distributed by TeX Live is based LuaMetaTeX.

However the request is about having a separate ConTeXt package which tracks upstream releases. That makes sense to have, and the new TeX Live infrastructure is more amenable to exporting a package tree.

By the way the TL2023 update contains a new `texlive.bin.context`, so adding an upstream ConTeXt is a matter of copying (or overriding) existing code.

TL;DR this request should remain open, but it's also quite doable especially after TL2023 gets merged.
