From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:16:51 +0000
Message-ID: <130310.c881046611@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881046611
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I manually adjust the library paths to include the version, it works:
```
$
  CHEZ=/nix/store/69ys5ichqp70bscm9a5nc7p3vs373f0m-chez-scheme-9.5.4/bin/scheme IDRIS2_LIBS=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/lib
  IDRIS2_DATA=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/support
  IDRIS2_PATH=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/base-0.4.0:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/contrib-0.4.0:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/network-0.4.0:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/prelude-0.4.0
  LD_LIBRARY_PATH=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/lib
  /nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/bin/.idris2-wrapped
     ____    __     _         ___                                           
    /  _/___/ /____(_)____   |__ \                                          
    / // __  / ___/ / ___/   __/ /     Version 0.4.0
  _/ // /_/ / /  / (__  )   / __/      https://www.idris-lang.org           
 /___/\__,_/_/  /_/____/   /____/      Type :? for help                     

Welcome to Idris 2.  Enjoy yourself!
Main> 
Bye for now!
```
