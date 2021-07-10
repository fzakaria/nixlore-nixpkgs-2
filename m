From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Sat, 10 Jul 2021 23:44:40 +0000
Message-ID: <129467.c877717718@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-877717718
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That there is a backport implies that there will be a minor release in the 2.36 series?

@sternenseemann Probably no; [quoting](https://sourceware.org/bugzilla/show_bug.cgi?id=28058#c5):

> I have added the patch to the 2.36 branch so that any distribution that uses that (rather than the official releases) will gain the fix.  It is not the same as a point release, but I hope that it will help.
