From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 30 Oct 2022 21:58:59 +0000
Message-ID: <191768.c1296359723@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1296359723
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apparently, it hasn't landed in the stable branch yet, which I hope will continue to be the case

It won't land in 22.05, but it will be part of 22.11 when it is branched off.

> As for the documentation part, can you please share the pain points you've encountered?

I have never used the module, but happened to upgrade a machine where this module was used. The error I ran into was the removal of `extraOptions` which just tells you that the option doesn't exist – it seems like it is missing a `mkRemovedOptionModule` at the very least.

 > from my understanding of it, there's no space for proper description of the migration path

The release notes are quite big, you can't give a step by step guide of course, but I think taking a few paragraphs to give an outline of what was removed in favor of what should be fine. It is also easier to remove superfluous information during release note editing than adding missing information…

> As another side note: oh God. With the half of the documentation gone due to a bug, and the release notes not being rendered because they aren't even up, the migration path really is horrific. I might have picked a wrong "good first issue", huh.

These things happen and we can sort them out! In this instance it seems to be a case of unfortunate timing, sadly.
