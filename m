From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Sat, 11 Jul 2020 12:34:07 +0000
Message-ID: <92791.c657056682@nixpkgs.nixlore.dev>
In-Reply-To: <92791@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#issuecomment-657056682
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also want to point out (in case it's useful to others) that both Ceph 14 and Ceph 15 have a race condition I found, which is why I'm still on Ceph 13:

https://tracker.ceph.com/issues/46124
