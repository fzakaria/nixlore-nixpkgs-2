From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] callCabal2nix: Use stdenvNoCC
Date: Sun, 27 Feb 2022 08:22:28 +0000
Message-ID: <161961.c1053350675@nixpkgs.nixlore.dev>
In-Reply-To: <161961@nixpkgs.nixlore.dev>
References: <161961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161961#issuecomment-1053350675
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, looking at these two derivations with `nix-diff`, it does appear that with this PR, `gcc-wrapper` is no longer pulled in.
