From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gringo: remove at 4.5.4
Date: Fri, 25 Nov 2022 08:27:19 +0000
Message-ID: <202792.c1327151557@nixpkgs.nixlore.dev>
In-Reply-To: <202792@nixpkgs.nixlore.dev>
References: <202792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202792#issuecomment-1327151557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What’s the point of providing an alias? Users can readily use the `clingo` attribute (which has been around for a while).

Some people might not know where to find the gringo binary. Anyway, if we don't have an alias then the appropriate `throw` should be added to `top-level/aliases.nix`.
