From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: fix hash of the patch
Date: Sun, 08 Jan 2023 17:25:33 +0000
Message-ID: <209714.c1374886286@nixpkgs.nixlore.dev>
In-Reply-To: <209714@nixpkgs.nixlore.dev>
References: <209714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209714#issuecomment-1374886286
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this @LeSuisse. What I don't understand is why:

- `nix-prefetch-url` returns the same hash from the original PR
- `nix-build -A pulseview` against master before this change doesn't fail with an invalid hash

Is there something different about we should generate hashes for patches?
