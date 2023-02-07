From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Tue, 07 Feb 2023 23:40:43 +0000
Message-ID: <214440.c1421653922@nixpkgs.nixlore.dev>
In-Reply-To: <214440@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1421653922
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the time to add a default to baseline would be when Zig support is added to the [nixpkgs builders](https://nixos.org/manual/nixpkgs/stable/#chap-language-support).

I'm in favor of just patching in the build argument for each package for now, to get us un-broken.
