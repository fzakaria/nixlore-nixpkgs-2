From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 21:57:36 +0000
Message-ID: <130310.c881038327@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881038327
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/.nix-profile/bin/idris2                                                                  3177ms  Thu 15 Jul 2021 04:54:56 PM CDT
     ____    __     _         ___                                           
    /  _/___/ /____(_)____   |__ \                                          
    / // __  / ___/ / ___/   __/ /     Version 0.4.0
  _/ // /_/ / /  / (__  )   / __/      https://www.idris-lang.org           
 /___/\__,_/_/  /_/____/   /____/      Type :? for help                     

Welcome to Idris 2.  Enjoy yourself!
Main> 10 + 20
30
Main> 
Bye for now!
```

Could you try setting `IDRIS2_{PATH,DATA,LIBS}`?

In particular, they should be set here: https://github.com/NixOS/nixpkgs/blob/dbb371403bf3b555d16df01108a8deb0f7c10650/pkgs/development/compilers/idris2/default.nix#L78-L80
