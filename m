From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: bypass environment variables from ld.so
Date: Wed, 03 Nov 2021 19:26:20 +0000
Message-ID: <143842.c959851611@nixpkgs.nixlore.dev>
In-Reply-To: <143842@nixpkgs.nixlore.dev>
References: <143842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143842#issuecomment-959851611
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also opened [a MR for upstream](https://invent.kde.org/plasma/kwin/-/merge_requests/1590), but it's not merged and may change later.

I wanted to comment on your MR, but I don't have an account upstream, so I'll say it here. I know you got some pushback for hardcoding a list of "safe" environment variables to pass through to `kwin`, but it bears mentioning that `kded` _does the same thing_.
