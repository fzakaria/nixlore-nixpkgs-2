From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Fri, 25 Sep 2020 06:50:30 +0000
Message-ID: <98634.c698756034@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-698756034
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > KiCad uses/requires a specially patched version of wxWidgets, which currently is at 3.0.4. KiCad themselves maintain a fork of wxWidgets with all patches required at https://gitlab.com/kicad/code/wxWidgets
>

I forgot an important part of the specification: **on macOS** :)

> as i understand it, kicad is (at least in linux) expected to work with upstream wxWidgets
> and it indeed works with 3.0, 3.1.3, 3.1.4
> (with the caveat of kicad issue 4431 which isn't resolved by using wxPython 4.1 and wxWidgets 3.1.4)

Yep, on Linux ;)
I don't know about 3.1.x on macOS. I think I tried 3.1.3 and that didn't work for me. So I went the road of least resistance and did what kicad-mac-builder does (Yes, they have a builder for KiCad on macOS ;) (https://gitlab.com/kicad/packaging/kicad-mac-builder))
