From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Tue, 21 Sep 2021 07:18:18 +0000
Message-ID: <138783.c923707627@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-923707627
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #53389. Build succeeds but libX11 is not found.

```
$ ./result/bin/drracket 
ffi-lib: could not load foreign library
  path: libX11.6.dylib
  system error: dlopen(libX11.6.dylib, 6): image not found
  context...:
   /nix/store/1pblhp16yjjhlayd0zz60y84g469x6y1-racket-8.2/share/racket/collects/ffi/unsafe.rkt:131:0: get-ffi-lib
   body of "/nix/store/1pblhp16yjjhlayd0zz60y84g469x6y1-racket-8.2/share/racket/pkgs/gui-lib/mred/private/wx/gtk/x11.rkt"
   body of "/nix/store/1pblhp16yjjhlayd0zz60y84g469x6y1-racket-8.2/share/racket/pkgs/gui-lib/mred/private/wx/platform.rkt"

```
