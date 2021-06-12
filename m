From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2021.q2.4 - chrono:995:42: internal compiler error: Segmentation fault
Date: Sat, 12 Jun 2021 21:46:21 +0000
Message-ID: <126663.c860116289@nixpkgs.nixlore.dev>
In-Reply-To: <126663@nixpkgs.nixlore.dev>
References: <126663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126663#issuecomment-860116289
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > internal compiler error: Segmentation fault
> 
> This looks weird, I’ll try rebuilding on Monday. Just a guess into the dark, could it be that you were running out of memory? (LLVM is quite large, so this can be a problem, especially when building on a tmpfs)

That was my thinking, but I have 16GB of RAM, and if that's not enough maybe we need to think of alternate strategies of managing it? 

I guess I'll try doing the rebuild within a TTY rather than in a desktop environment to squeeze out a bit more to see if that's what I need. Will let you know if that works but I'm sure people are going to bump into this at some some point right? :) 

Thanks for replying and your hard work!
