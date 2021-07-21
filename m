From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Wed, 21 Jul 2021 16:58:32 +0000
Message-ID: <127461.c884343144@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-884343144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary change I was thinking about was that networkmanager now relies on nftables as its firewall backend. And yes, I stumbled upon your use of `mkForce` there. Is `mkDefault` not possible? That would leave some wiggle-room for endusers to do what ever they feel like.
