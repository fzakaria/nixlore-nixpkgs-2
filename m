From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 19:52:29 +0000
Message-ID: <194099.c1431937989@nixpkgs.nixlore.dev>
In-Reply-To: <194099@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#issuecomment-1431937989
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @afh This needs to wait until #214440 gets merged as the issue is not with Zig, rather than Tigerbeetle.

I assume you meant to say that the issue is with Zig, and not Tigerbeetle? :) Just to clarify.

Either way, we can definitely still land this, no matter the state of the Zig building situation, because you pass `-Dcpu=baseline`. Is there a reason you think otherwise?

In the next day or so, assuming the author of that PR doesn't respond to my comment, I'm going to PR a fix for the reproducibility of the Zig compiler itself (*not* what it creates), but again, that's not required to land this specific package at all.

(Let me know if any of that isn't clear.)
