From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 16 May 2021 20:51:32 +0000
Message-ID: <121490.c841875908@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-841875908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Does anybody have a smart idea what tool to use for a review? :sweat_smile: `git show` in a `less` seems quite painful already ^^
* AFAICS also automagically created files are touched. Shouldn't we exclude these? (or fix the upstream tools)
* According to the labels this would cause a full stdenv rebuild (and from the changes I've seen in `pkgs/stdenv` this seems correct). Given that this is likely a candidate for staging, are we sure that this will be ready on time before the branchoff (which is on friday IIRC, cc @NixOS/release-engineers )
