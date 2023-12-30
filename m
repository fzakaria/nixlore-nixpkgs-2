From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Sat, 30 Dec 2023 01:39:06 +0000
Message-ID: <253179.r1799261106@nixpkgs.nixlore.dev>
In-Reply-To: <253179@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#pullrequestreview-1799261106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few minor comments.
- can remove gcc from the list of inputs
- can remove llzlib, lbzip2  (this should make darwin build)
- can revert change to all-packages.nix and do the boost override in the salmon package.
