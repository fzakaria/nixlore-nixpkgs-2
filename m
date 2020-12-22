From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_lqx: init at 5.9.15
Date: Tue, 22 Dec 2020 10:01:11 +0000
Message-ID: <107148.c749458156@nixpkgs.nixlore.dev>
In-Reply-To: <107148@nixpkgs.nixlore.dev>
References: <107148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107148#issuecomment-749458156
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, "needs merger" needs to be set explicitly since approval does not mean the same thing for everybody. This is actually a good example: It's clear that @andresilva ran nixpkgs-review on this. The approval may just mean that nixpkgs-review passed, or it may mean that they also read the diff in detail and think this is good for merge ("would do it themselves if they could"). Both are valuable contributions, but unfortunately marvin can't distinguish the two. So the "needs merge" label needs to be explicitly set as a "stronger"/more clearly defined version of approval. I don't like the UX of this very much, but I haven't come up with something much better yet either. I have thought of scanning for the word "merge" in the text of an approving review, maybe that will make it feel a bit more natural.

There's still a bug here though. Marvin set the status to "awaiting changes" after your self review, which it shouldn't do. See https://github.com/timokau/marvin-mk2/issues/104.
