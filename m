From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Thu, 25 May 2023 23:29:13 +0000
Message-ID: <233511.r1444773265@nixpkgs.nixlore.dev>
In-Reply-To: <233511@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#pullrequestreview-1444773265
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me too. I'll second Sandro's minor lexicographical ordering nit, but the `dontNpmPrune` install hook change looks fine enough for me

(I wish it were reasonable to separate prune/install into separate hooks entirely, but it really sorta has to happen in the middle there, so this is acceptable for now)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
