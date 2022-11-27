From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 19:58:07 +0000
Message-ID: <201859.c1328327407@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328327407
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, did we ever considering patching `python27` for the few actual valid use cases for it (as a build dependency vs runtime dependency?).

We should definitely apply the appropriate patches on 22.11 and 22.05 if this isn't backported. But if nobody steps up to do that work, we *have* to mark it insecure there.
Let's merge this now and backport in a few days only if nobody patches python2 on the stable branches.
