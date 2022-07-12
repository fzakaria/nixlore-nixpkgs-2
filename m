From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] poetry2nix: 1.30.0 -> 1.31.0
Date: Tue, 12 Jul 2022 10:11:24 +0000
Message-ID: <180866.r1035555384@nixpkgs.nixlore.dev>
In-Reply-To: <180866@nixpkgs.nixlore.dev>
References: <180866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180866#pullrequestreview-1035555384
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After removing `~/.cache/pypoetry` (I assume that previous Poetry version did corrupt them) this fixes the issue with missing hashes for me.

Reviewed-by: sugar700 <sugar700@users.noreply.github.com>
