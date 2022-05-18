From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pkgconfig: fix pkg-config not always being in PATH
Date: Wed, 18 May 2022 21:21:35 +0000
Message-ID: <171270.c1130564117@nixpkgs.nixlore.dev>
In-Reply-To: <171270@nixpkgs.nixlore.dev>
References: <171270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171270#issuecomment-1130564117
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage's a complete mess in this situation, because it actually runs `pkg-config` at runtime in some cases (it can call Cython on-demand). So I think this should be solved on the Sage side.
