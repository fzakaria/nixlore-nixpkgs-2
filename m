From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scheme48: refactor and add siraben as maintainer
Date: Wed, 24 Feb 2021 08:25:33 +0000
Message-ID: <114214.c784899572@nixpkgs.nixlore.dev>
In-Reply-To: <114214@nixpkgs.nixlore.dev>
References: <114214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114214#issuecomment-784899572
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demonstration that it works

```ShellSession
$ ./result/bin/scheme48 
Welcome to Scheme 48 1.9.2 
See http://s48.org/ for more information.
Please report bugs to scheme-48-bugs@s48.org.
Get more information at http://www.s48.org/.
Type ,? (comma question-mark) for help.
> (define (factorial n) (if (= 0 n) 1 (* n (factorial (- n 1)))))
; no values returned
> (factorial 6)
720
> 
```
