From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: add some reverse dependencies to passthru.tests
Date: Mon, 07 Mar 2022 18:14:31 +0000
Message-ID: <159637.c1060983455@nixpkgs.nixlore.dev>
In-Reply-To: <159637@nixpkgs.nixlore.dev>
References: <159637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159637#issuecomment-1060983455
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to build a packages all passthru.tests

if your doing nixpkgs-review, `nix-build ./nixpkgs -A <pkg>.tests`
