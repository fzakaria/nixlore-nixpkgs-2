From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sat, 25 Jun 2022 05:38:42 +0000
Message-ID: <171928.c1166198214@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1166198214
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About when can we expect this issue to be fixed?

When my PC doesn't heat up the whole room trying to build this :P

Jokes aside, just like @superherointj  said, I got it to build, then it has broken again and times limited what I can invest right now to fix it.

> > About when can we expect this issue to be fixed?
> 
> I have extracted the fix for 4_0 and 4_2, in case that helps you. Feel free to review at: #178881
> 
> 4_4 and 5 still errors. (There was some other newer change that broke it (again). I haven't bisected it.)

Will do it, thanks. At least, for now, we should have a 4.0 and 4.2 working.

As soon as I have some time I will try to dig in https://github.com/NixOS/nixpkgs/pull/172009 and rebase with https://github.com/NixOS/nixpkgs/pull/178881.
