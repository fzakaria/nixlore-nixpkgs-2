From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/flakes: move eachSystem from flake-utils
Date: Thu, 05 May 2022 23:34:40 +0000
Message-ID: <171235.c1119139270@nixpkgs.nixlore.dev>
In-Reply-To: <171235@nixpkgs.nixlore.dev>
References: <171235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171235#issuecomment-1119139270
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how this is any better than just using `flake-utils` directly. The whole point of the request was that `eachSystem` is such an incredibly common thing to need that nixpkgs really should provide it directly (especially since `eachDefaultSystem`'s definition is based on what hydra supports for nixpkgs). Writing `lib-aggregate.lib.flake-utils.eachSystem` really doesn't help anything.
