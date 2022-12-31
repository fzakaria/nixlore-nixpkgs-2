From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nixos/webhook: init
Date: Sat, 31 Dec 2022 23:49:24 +0000
Message-ID: <208547.c1368295099@nixpkgs.nixlore.dev>
In-Reply-To: <208547@nixpkgs.nixlore.dev>
References: <208547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208547#issuecomment-1368295099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting commits should generally be done with `git cherry-pick -x ...`, to preserve the link to the original commit. If that cannot be done, I think the commit message should explain why it the commit doesn't apply cleanly onto the target branch.
