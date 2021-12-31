From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 06:17:49 +0000
Message-ID: <152840.c1003282557@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003282557
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I wasn't aware that aarch64-darwin was Tier 3 with limited support. They official official packages for aarch64-darwin on the [Downloads page](https://julialang.org/downloads/) which gave me a false sense of hope. That would certainly explain why things are broken upstream.

I'm also not sure how to best handle this. Should it be marked `broken`? Perhaps it's not even worth packaging it in nixpkgs until it becomes more stable?
