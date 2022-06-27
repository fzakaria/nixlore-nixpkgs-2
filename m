From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Mon, 27 Jun 2022 00:54:57 +0000
Message-ID: <178880.c1166704402@nixpkgs.nixlore.dev>
In-Reply-To: <178880@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#issuecomment-1166704402
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took the opportunity to do some research and reverted the last change to keepassxc (https://github.com/NixOS/nixpkgs/commit/1daf0125afd9c44723d16f6b3dad5fcbc3cde858). When reverting the linked commit the tests work. With the commit the tests are broken.

Now that's a surprise! Thanks.

> klemensn you are the author of that commit, so it is not someone else regression and I would appreciate it if you could take a look why the tests are broken and try to fix them.

I'll do that once I'm at a real computer again in a few days.
