From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 23 Aug 2023 23:07:07 +0000
Message-ID: <237439.c1690757163@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1690757163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is not up-to-date with the latest intentions and that's why I'm still leaving it as a draft. I will mark the PR as ready to review once it's up-to-date and mergeable. I will work hard to get to that point before the scheduled date.

Okay; when you do update this with the mechanism described above would you please ping me?

Disabling (parts of) CI seems like quite a sledgehammer.  Not excited about that being the only alternative to "submit a separate PR, wait for it to merge, wait for the channel to advance."  It would be much better if the cache were used only *as a cache* rather than as a source of truth.

Maybe there's some fundamental reason why it can't work that way.  I'll wait for the undraftified PR to see if that's the case.  I just don't want to make the "ofborg problem" (our CI tool lives in a different tree than the code it does CI upon) worse than it already is.
