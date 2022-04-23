From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Sat, 23 Apr 2022 07:35:16 +0000
Message-ID: <168650.c1107414050@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107414050
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, yeah, I don't think that expression should be setting the `system` attribute... it leaves you with no way of saying "I want a native compile".  Or of using those expressions on any other `buildPlatform` than the one that is hardcoded in the `system` attribute.

But I think that's a concern to be left for a separate PR.
