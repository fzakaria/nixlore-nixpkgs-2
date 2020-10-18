From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Giara init
Date: Sun, 18 Oct 2020 08:46:13 +0000
Message-ID: <99188.c711136603@nixpkgs.nixlore.dev>
In-Reply-To: <99188@nixpkgs.nixlore.dev>
References: <99188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99188#issuecomment-711136603
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh odd, what made Marvin think @bqv agreed to do a review? @timokau

Basically any comment from somebody that is not the PR-author is treated as a potential "review". Its a heuristic of course, with the intent to keep the "needs reviewer" queue as uncluttered as possible. If its inaccurate, you can always set it back or wait until it times out. But I think its usually accurate.

> I think such a response is surprising as a potential reviewer who doesn't have time right now could just set the awaiting_reviewer manually.

I think relying on that would mean much more manual status changes, which probably just won't happen. Then the "needs reviewer" queue has a bunch of PRs that actually are already in review, which can be demotivating when going through the queue manually and which can waste reviewer capacity when marvin assigns reviewers.

The name of the label maybe isn't ideal. "awaiting_reviwer" means that the PR is currently in review, and marvin is not sure weather or not the reviewer has actually requested any changes. The only difference to "awaiting_changes" is that marvin will eventually time out "awaiting_reviwer" back to "needs_reviewer".
