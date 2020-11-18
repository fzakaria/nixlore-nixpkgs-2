From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.debugpy fails to build with Python 3
Date: Wed, 18 Nov 2020 06:02:28 +0000
Message-ID: <104125.c729450664@nixpkgs.nixlore.dev>
In-Reply-To: <104125@nixpkgs.nixlore.dev>
References: <104125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104125#issuecomment-729450664
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed down the commit that introduced this issue to 4bfbcbeb383 `python3Packages.greenlet: 0.4.16 -> 0.4.17`. It seems like this is a bug in greenlet, but I will look into it a bit more.
