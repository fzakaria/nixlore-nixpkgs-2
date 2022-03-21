From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Mon, 21 Mar 2022 10:42:02 +0000
Message-ID: <146275.c1073741347@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1073741347
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the rest of our infrastructure ([`index-debuginfo.cc`](https://github.com/NixOS/nixos-channel-scripts/blob/46e717bce09735bc274673088864b5876a05511b/index-debuginfo.cc#L34), [dwarffs](https://github.com/edolstra/dwarffs/blob/e768ce3239156de05f7ff3210d86a80762730f30/dwarffs.cc#L39)) handles non-standard build IDs, so this change is not enough to support those.
