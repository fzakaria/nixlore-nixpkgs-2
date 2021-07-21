From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ppp: 2.4.8 -> 2.4.9
Date: Wed, 21 Jul 2021 14:46:35 +0000
Message-ID: <130853.c884248781@nixpkgs.nixlore.dev>
In-Reply-To: <130853@nixpkgs.nixlore.dev>
References: <130853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130853#issuecomment-884248781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPv6 configuration now happens via rtnetlink, so we just needed to add AF_NETLINK into the mix.

**Sent over the internet using pppd-2.4.9**
