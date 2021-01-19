From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2html: 2020.2 -> 2021
Date: Tue, 19 Jan 2021 18:40:16 +0000
Message-ID: <109993.c763043148@nixpkgs.nixlore.dev>
In-Reply-To: <109993@nixpkgs.nixlore.dev>
References: <109993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109993#issuecomment-763043148
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm, thanks!

```
λ curl -O https://raw.githubusercontent.com/latex2html/latex2html/master/tests/basic.tex
λ curl -O https://raw.githubusercontent.com/latex2html/latex2html/master/tests/basicinc.tex
λ nix-shell --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/pull/109993/head -p latex2html --run 'latex2html basic.tex'
λ xdg-open basic/index.html
```
