From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't discard string context from ContentAddressed derivations
Date: Wed, 01 Feb 2023 21:46:22 +0000
Message-ID: <214044.c1412779561@nixpkgs.nixlore.dev>
In-Reply-To: <214044@nixpkgs.nixlore.dev>
References: <214044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214044#issuecomment-1412779561
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @trofi, thanks for the heads-up!

I am not currently using CA derivations so this will not directly affect me, but I guess that this should be an extra motivation to fix the underlying bug in nix, as it could bite us again if CA derivations would become more widely used.
