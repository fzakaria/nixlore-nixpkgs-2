From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.spsdk: fix build by relaxing versions
Date: Sun, 04 Dec 2022 08:08:31 +0000
Message-ID: <203343.c1336345912@nixpkgs.nixlore.dev>
In-Reply-To: <203343@nixpkgs.nixlore.dev>
References: <203343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203343#issuecomment-1336345912
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved `pyocd` to `python-modules` and kept an alias to it in the top-level. From its GitHub README, it looks like it also provides a command line tool as an application.

@ofborg build python310Packages.spsdk python39Packages.spsdk
