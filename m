From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver-text command missing
Date: Sun, 10 Oct 2021 16:36:54 +0000
Message-ID: <141183.c939512879@nixpkgs.nixlore.dev>
In-Reply-To: <141183@nixpkgs.nixlore.dev>
References: <141183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141183#issuecomment-939512879
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It used to be in the  package, as can be seen from this diff:
>https://github.com/NixOS/nixpkgs/commit/56490749add178fbcdb319eeb1081af761430f2e#diff-dd9b750c2171ced1431e1ce5a45cefff0e1f80ffc1edf07c7521e1938c92a561L39-L41
> The same applies to  `xscreensaver-getimage-file` which was also removed by that commit

«removed» here means «same lack of special measures as before» (the lines you cite are just fixes for the installed stuff), but upstream underwent a major rewrite.

(Not saying that fix is not most welcome, just that this was not a _removal_ as much as lack of finding out what to do now)

Apparently the scripts are there in the tarball, maybe they need manual copying now, not sure
