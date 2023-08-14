From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation.makeScope: Make `overrideScope` consistent with `makeScopeWithSplicing`
Date: Mon, 14 Aug 2023 05:25:10 +0000
Message-ID: <248988.rc1292984930@nixpkgs.nixlore.dev>
In-Reply-To: <248988.patch.3c1f82f99ee0@nixpkgs.nixlore.dev>
References: <248988@nixpkgs.nixlore.dev> <248988.patch.3c1f82f99ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248988#discussion_r1292984930
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix

@infinisil 

My plan now is to backport the first commit to 23.05 so users can support stable and unstable at the same time

Didn't make sense to not add a warning to unstable
