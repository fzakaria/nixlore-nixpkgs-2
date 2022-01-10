From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: fix cross compilation and set strictDeps
Date: Mon, 10 Jan 2022 14:54:15 +0000
Message-ID: <154094.r847921311@nixpkgs.nixlore.dev>
In-Reply-To: <154094@nixpkgs.nixlore.dev>
References: <154094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154094#pullrequestreview-847921311
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 154094` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python310Packages.aria2p

  8 packages built:

- aria (aria2)
- kiwix
- persepolis
- python39Packages.aria2p
- tartube
- tartube-yt-dlp
- uget
- uget-integrator

---

python310Packages.aria2p already failing on Hydra because of trio 0.19 not with Py310.

aria2 doc is still built with spinx.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
