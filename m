From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone-scheme: 0.30.0 -> 0.34.0
Date: Tue, 11 Jan 2022 09:53:38 +0000
Message-ID: <154490.c1009776694@nixpkgs.nixlore.dev>
In-Reply-To: <154490@nixpkgs.nixlore.dev>
References: <154490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154490#issuecomment-1009776694
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell-session
$ /nix/store/chss05ynl0jzwmpids08i0siafrzyich-cyclone-0.34.0/bin/icyc 

              :@ 
            @@@  
          @@@@:  
        `@@@@@+  
       .@@@+@@@ 
       @@     @@     Cyclone Scheme->C compiler
      ,@             http://justinethier.github.io/cyclone/
      '@        
      .@             (c) 2014-2022 Justin Ethier
       @@     #@     Version 0.34.0 
       `@@@#@@@.
        #@@@@@   
        +@@@+    
        @@#      
      `@.  
     
cyclone> (define (factorial n) (if (= 0 n) 1 (* n (factorial (- n 1)))))  
ok
cyclone> (factorial 6)
720
cyclone> ^D
```
