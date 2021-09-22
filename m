From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Wed, 22 Sep 2021 21:16:07 +0000
Message-ID: <138783.c925336674@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-925336674
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New error
```
$ ./result/bin/drracket 
gdk_x11_display_get_xdisplay: implementation not found; arguments: #<cpointer>
  context...:
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/pkgs/gui-lib/mred/private/wx/gtk/dc.rkt:56:2
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/collects/racket/private/class-internal.rkt:3607:0: continue-make-object
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/collects/racket/private/class-internal.rkt:3581:0: do-make-object/real-class
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/pkgs/gui-lib/framework/splash.rkt:196:3
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/pkgs/gui-lib/framework/splash.rkt:76:5
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/pkgs/gui-lib/mred/private/wx/common/queue.rkt:435:6
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/pkgs/gui-lib/mred/private/wx/common/queue.rkt:486:32
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/collects/racket/private/more-scheme.rkt:148:2: call-with-break-parameterization
   /nix/store/g4q2dgrc6w9iqrclgfardlriwir7f6r4-racket-8.2/share/racket/pkgs/gui-lib/mred/private/wx/common/queue.rkt:370:11: eventspace-handler-thread-proc
invalid memory reference.  Some debugging context lost
```
