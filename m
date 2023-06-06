From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Browserpass native binary doesn't work
Date: Tue, 06 Jun 2023 11:05:44 +0000
Message-ID: <236074.c1578486996@nixpkgs.nixlore.dev>
In-Reply-To: <236074@nixpkgs.nixlore.dev>
References: <236074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236074#issuecomment-1578486996
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !
I am the author of the commit of https://github.com/NixOS/nixpkgs/commit/2d0df979436efb4dd24fe0ffffe787fd99b6191c

I am trying to understand what went wrong so that we can prevent this from happening

@B4dM4n where are you seeing wrong interpreter ?

```
ldd /nix/store/dnpx8d8d3yayd3ly05cw0dfp50djnz2h-browserpass-3.1.0/bin/.browserpass-wrapped
	statically linked
```
