From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Wed, 15 Apr 2026 01:30:48 +0000
Message-ID: <132206.c4248507502@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-4248507502
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right that nodejs versions were the blocker for bringing it into nixpkgs.
https://github.com/sund3RRR/tuxedo-nixos/blob/master/flake.nix shows that getting TCC working requires using NixOS 22.11 and explicitly allowing some known insecure versions of electron and nodejs.
