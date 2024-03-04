From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 19:22:50 +0000
Message-ID: <248547.r1915121393@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#pullrequestreview-1915121393
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@Ma27 I'd like to disagree, I think the bar you proposed is untimely. Generally, a policy like that discourages incremental changes, and in this case might damage @oxij's motivation to finish the work.

> default or not, this is a non-trivial patch...

In the current form the patch is applied conditionally, for users explicitly to opt in. I do find this convincing.

>  include that (and subsequently maintain it!)

If the author and other interested parties disappear (which I don't find likely at this point) and maintenance becomes a burden we can always remove the patch...

You're absolutely right that we must consult with the upstream, and @oxij is probably most fit to initiate the conversation, but the way I see it this can be done in parallel with merging and testing.

What do you think?

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
