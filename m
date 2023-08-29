From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Tue, 29 Aug 2023 19:54:34 +0000
Message-ID: <250885.c1698043407@nixpkgs.nixlore.dev>
In-Reply-To: <250885@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#issuecomment-1698043407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ironically blocks channel updates because it includes case-sensitive duplicate packages, which is exactly the point, we want to test that! :smile:

I'm looking into fixing this :)

Edit: https://github.com/NixOS/nixpkgs/pull/252210 fixes this
