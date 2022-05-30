From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 1.28.2 -> 1.30.0
Date: Mon, 30 May 2022 20:52:25 +0000
Message-ID: <175488.c1141470502@nixpkgs.nixlore.dev>
In-Reply-To: <175488@nixpkgs.nixlore.dev>
References: <175488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175488#issuecomment-1141470502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re-applying that commit (while accounting for the line number change) should be enough.

It is not since that's not a permanent change. You have to fix it elsewhere, e.g. `pkgs/development/node-packages/overrides.nix`.
