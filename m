From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Mon, 15 Jan 2024 11:13:26 +0000
Message-ID: <233509.c1891948735@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-1891948735
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build when cloned manually outside of Nix. However it was doing way more than what I saw with Nix and it also downloaded a lot more dependencies, so I think this might be due to Tabby being a Yarn monorepo that I unfortunately have no idea how to build correctly — definitely need some guidance from people more familiar with `yarn2nix` and building monorepo Node.js projects in general
