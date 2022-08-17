From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjaylink: 0.2.0 -> 0.3.0
Date: Wed, 17 Aug 2022 18:53:27 +0000
Message-ID: <186979.r1076245872@nixpkgs.nixlore.dev>
In-Reply-To: <186979@nixpkgs.nixlore.dev>
References: <186979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186979#pullrequestreview-1076245872
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good to me.

I also tested compilation and execution with flashrom using `flashrom -p jlink_spi`, but it couldn't find a programmer since I don't have an JLink device. It should work though.
