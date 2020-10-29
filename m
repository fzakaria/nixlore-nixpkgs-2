From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: needs Xext build input when x11 is enabled
Date: Thu, 29 Oct 2020 13:08:53 +0000
Message-ID: <102032.c718741156@nixpkgs.nixlore.dev>
In-Reply-To: <102032@nixpkgs.nixlore.dev>
References: <102032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102032#issuecomment-718741156
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `10.rebuild-linux: 1001-2500` labels

@paralin This needs to PR against `staging` because it's a mass rebuild, please rebase it and change the target branch using Github's `Edit` button above.

I've built the PR on top of `master`, there it builds fine, so beyond that, this is good to merge (rationale in https://github.com/NixOS/nixpkgs/issues/102023#issuecomment-718732137).
