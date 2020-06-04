From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio{,-headless}-experimental: 0.18.26 -> 0.18.29
Date: Thu, 04 Jun 2020 06:53:36 +0000
Message-ID: <89404.c638642193@nixpkgs.nixlore.dev>
In-Reply-To: <89404@nixpkgs.nixlore.dev>
References: <89404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89404#issuecomment-638642193
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to backport this change to 20.03?

I'm not sure, since currently experimental on 20.03 is still at version 0.17.x. On the other hand:
- It's a leaf package.
- It makes sense to have the latest version of factorio available, to be able to play on servers.
