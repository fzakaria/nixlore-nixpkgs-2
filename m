From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Thu, 12 Aug 2021 16:12:17 +0000
Message-ID: <133258.c897768642@nixpkgs.nixlore.dev>
In-Reply-To: <133258@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#issuecomment-897768642
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want the same environment as the derivation during `nix-build` sees, I would try: `nix-shell --pure -A libint` this is as close as you get (no sandboxing though).
