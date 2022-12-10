From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.3
Date: Sat, 10 Dec 2022 16:12:02 +0000
Message-ID: <203304.c1345296933@nixpkgs.nixlore.dev>
In-Reply-To: <203304@nixpkgs.nixlore.dev>
References: <203304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203304#issuecomment-1345296933
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the feedback. Indeed, the upstream mixes a few weird things into the source (Java and JNI libs) and the build system structure appears to me a bit confusing.
> 
> Instead of marking the package x86_64-linux only, may it be preferrable to mark it as broken on non-x86_64-linux?

I'm not qualified to answer that, and the manual doesn't seem to give much clue. But if you're thinking that broken means "it's supposed to work on this platform, but doesn't", rather than it just not being intended to, then that makes sense to me! (But take that with a pinch of salt).
