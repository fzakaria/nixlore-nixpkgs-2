From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix NIX_* environment propagations to scons
Date: Fri, 17 Feb 2023 07:35:34 +0000
Message-ID: <213030.c1434241535@nixpkgs.nixlore.dev>
In-Reply-To: <213030@nixpkgs.nixlore.dev>
References: <213030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213030#issuecomment-1434241535
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/210004 exposed variable filtering in many `scons` packages. `godot` was one of them: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1406760748

The PR was reverted since and might not fail `godot` build anymore. But it still does variable filtering for some crucial `$NIX_*` variables. Or did upstream introduce do full `ENV` propagation to every command call?
