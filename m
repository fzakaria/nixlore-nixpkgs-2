From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 26 Sep 2022 19:55:32 +0000
Message-ID: <170215.c1258545467@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1258545467
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 of which might be related to the changes here (because it involved the __vector128 type).

I ran into trouble with that in https://github.com/NixOS/nixpkgs/pull/192670 without this PR.  Let me know if you have any clues on how to deal with that, or if you've ever seen it come up before.

> I didn't investigate further, preferring to start a build based on the newly-pushed commits, I'll let you know how it turns out.

Please do let me know if there are any failures, and which packages they occur in, and I'll look at them.

Also, we have a NixOS installer now: https://github.com/NixOS/nixpkgs/pull/192672
