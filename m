From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 28 Jan 2022 19:24:34 +0000
Message-ID: <122420.c1024535561@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1024535561
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LionsAd I'm updating my `9p-darwin` branch to incorporate as much of this feedback as I can, since most of it is pretty small. I am very much, however, NOT a C programmer, nor do I really understand much about filesystem calls at this level. If there's any chance you could tackle this dirent issue to their satisfaction, it would dramatically increase the likelihood of this getting completed for 7.0, and I can likely deal with all the other changes unless they want other major reworking.

For example, I've filed a radar with apple re the syscall and will look into a test case etc. there, since they're worried about future breakage. I can also add to the patch notes per the comments and remove the superfluous header stuff.
