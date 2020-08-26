From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: fix build with bison-3.7
Date: Wed, 26 Aug 2020 18:00:43 +0000
Message-ID: <96309.r475730091@nixpkgs.nixlore.dev>
In-Reply-To: <96309@nixpkgs.nixlore.dev>
References: <96309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96309#pullrequestreview-475730091
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I came up with almost the same resolution.

Maybe we can fetch the patch straight from upstream (`https://github.com/qtwebkit/qtwebkit/commit/d92b11fea65364fefa700249bd3340e0cd4c5b31.patch`), but this changes absolutely nothing (the `sha256` sum is the same).

I built qgis on top of the fixed qtwebkit, everything fine for me (I did not dare running all nix-review on this one… qgis was long enough).

Reviewed-by: lsix <lsix@users.noreply.github.com>
