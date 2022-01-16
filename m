From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] haskellPackages: update stackage and hackage
Date: Sun, 16 Jan 2022 21:37:17 +0000
Message-ID: <154461.c1013957229@nixpkgs.nixlore.dev>
In-Reply-To: <154461@nixpkgs.nixlore.dev>
References: <154461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154461#issuecomment-1013957229
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> b) using `aeson 2` for the package.

A solution without the use of aeson >= 2.0 would be preferred. aeson is an extremely common place dependency and the need for having matched versions across the dependency graph makes overriding in an upgrade to the dependency a nightmare.
