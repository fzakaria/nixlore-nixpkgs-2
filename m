From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: fix builds
Date: Mon, 09 May 2022 23:33:24 +0000
Message-ID: <154076.r966944063@nixpkgs.nixlore.dev>
In-Reply-To: <154076@nixpkgs.nixlore.dev>
References: <154076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154076#pullrequestreview-966944063
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From my small research, it seems in nixpkgs fetchpatch from sourceforge is mainly used for fetching patches that are on the forum or other resources in sourceforge, but I haven't found a fetchpatch that fetches from a Git / SVN commit, so I think it should be fine as-is.

This fixes two [Hydra](https://hydra.nixos.org/build/175336728) [builds](https://hydra.nixos.org/build/175365973), so I'm linking this here:

ZHF: #172160

---

Result of `nixpkgs-review pr 154076` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- codeblocks
- codeblocksFull

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
