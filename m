From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add host platform to rlib hash suffix
Date: Sun, 29 Nov 2020 03:24:16 +0000
Message-ID: <105305.c735337443@nixpkgs.nixlore.dev>
In-Reply-To: <105305@nixpkgs.nixlore.dev>
References: <105305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105305#issuecomment-735337443
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `buildRustCrateTests` because they check the specific hash value. We should probably just allow any hash, but that will require rewriting the test infrastructure a bit.
