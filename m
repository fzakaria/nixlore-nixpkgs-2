From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sun, 10 Jul 2022 21:41:33 +0000
Message-ID: <178880.c1179804984@nixpkgs.nixlore.dev>
In-Reply-To: <178880@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#issuecomment-1179804984
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll do that once I'm at a real computer again in a few days.

I looked into the test failure but did not find out why it breaks.
I'll open a separate PR to revert #175104.

This PR has no effect on the nixpkg test, so I should be good to merge both before and after the revert.
