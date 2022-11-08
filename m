From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Tue, 08 Nov 2022 12:39:49 +0000
Message-ID: <199504.c1307151963@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1307151963
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Earlier I said

>  Something like `mkAtLeast` will solve my problem.

What you're doing implicitly covers this, so even better from that point of view :+1:

One thing I want to mention, though, is that now all of `boot.kernel.sysctl` behaves one way with the exception of this key - this becomes deserving of a release notes entry.

This inconsistent behaviour may or may not be desirable... but if I'm going to argue that it is desirable I can see that there could be other options that we could apply specific logic on like you're doing. Could be very nice :+1:

Overall I think this PR is a good way forward. Great work :tada:
