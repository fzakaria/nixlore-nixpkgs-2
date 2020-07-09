From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: init at 2020-07-01
Date: Thu, 09 Jul 2020 20:21:08 +0000
Message-ID: <92336.c656332217@nixpkgs.nixlore.dev>
In-Reply-To: <92336@nixpkgs.nixlore.dev>
References: <92336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92336#issuecomment-656332217
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't use any of those desktops and I don't know anyone who does, so I'm bouncing this to someone else for testing

This might be a bit controversial, but I would say runtime testing is at most a "nice to have" for a review. In my mind, the reviewers job is to check that the actual diff is good and does not obviously break anything (i.e. breaks at build or test time). For the runtime testing its sufficient to trust the PR author.

Also if you *do* want find someone who could test this, it would be preferable to actively look someone up (for example with `git log`) and ping them. Setting it back to `needs_reviewer` will only assign some other random reviewer which likely doesn't have the needed expertise / setup either.

Anyway, thanks for the reviews @fgaz and @symphorien :)
