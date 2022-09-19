From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Neutralino
Date: Mon, 19 Sep 2022 00:12:15 +0000
Message-ID: <190686.c1250418825@nixpkgs.nixlore.dev>
In-Reply-To: <190686@nixpkgs.nixlore.dev>
References: <190686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190686#issuecomment-1250418825
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the packages to use are:

```
gdk-pixbuf
glib
gtk3
webkitgtk
xorg.libX11
xorg.libxcb
xorg.libXrandr
stdenv.cc.cc.lib
```

I'm not 100% certain howevr, and it is logging what looks like errors (although it also looks as though it basically works); I will see if I can find out if the errors are expected. If someone with more experience could compare the list of libraries to link in Neutralino's build configuration JSON with the above list of Nix packages and confirm if I've got the right selection, that would be great!

[EDIT: the accidental close was a wrong button trying to add a newline to the text of this comment. GitHub's UI might be a little over-eager with the keyboard or something.]
