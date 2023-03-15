From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: use OpenSSL 1.1.x instead of 3.x
Date: Wed, 15 Mar 2023 17:18:17 +0000
Message-ID: <221333.c1470439110@nixpkgs.nixlore.dev>
In-Reply-To: <221333@nixpkgs.nixlore.dev>
References: <221333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221333#issuecomment-1470439110
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why can't we just backport the `easyrsa` update?

We could, but it's a minor version update (3.0.8 -> 3.1.2) so has some potential for breakage.
Either is fine by me, I just thought the minimal fix would make sense for stable.
