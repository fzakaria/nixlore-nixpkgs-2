From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Sun, 15 Jan 2023 10:44:50 +0000
Message-ID: <210705.c1383117137@nixpkgs.nixlore.dev>
In-Reply-To: <210705@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#issuecomment-1383117137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add the error you saw in `ceph -s` as well as how you set up the dashboard? It would be good to know, so we can add a test to keep this working in the future.

I would also be interested to know where ceph defines those python dependencies. Ideally we'd be looking them up, but I can't find `routes` anywhere in the 16.2.10 tarball.
