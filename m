From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Wed, 06 Jan 2021 01:37:47 +0000
Message-ID: <107721.c755019922@nixpkgs.nixlore.dev>
In-Reply-To: <107721@nixpkgs.nixlore.dev>
References: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721#issuecomment-755019922
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce this on macOS. The `(texlive.combine { inherit (texlive) scheme-basic latexmk cm-super; })` builds just fine.
