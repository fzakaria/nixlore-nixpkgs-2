From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Fri, 14 Apr 2023 11:58:44 +0000
Message-ID: <201562.c1508395408@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1508395408
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for dragging out this PR. I am sure that it's not easy to review when you have to go a month between each of my contributions! :D
> 
> I believe each of the outstanding TODOs in [#201562 (comment)](https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1369843251) are still true.
> 
> In addition, I need to fix up the conflicts that have crept in with my delays.
> 
> I'm very happy to go through the conflicts and clean this up in preparation for 23.05.
> 
> My personal preference is to defer the the remaining TODOs as issues. I might even be able to convince one or more of my colleagues to help out with some of this once the package is in their hands.
> 
> WDYT?

My POV on this as a NixOS developer (to "cite" another NixOS developer): "The key to another large scale open source contribution is small self-contained changes that can be merged and reviewed".

Following this, I am against trying to get this PR to perfection, it's anti-productive, and it won't get merged any time soon if we do it this way.

I would very much see this package as an experimental one and further cleanups to complete the todolist.

Maybe the cutoff can be the package, a very "basic" working NixOS module, you choose, but if you want to get it in 23.05, don't hesitate to split it and say this TODO is for next PRs and we can always backport stuff if it makes sense. :)
