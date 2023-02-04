From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: fix cross compilation
Date: Sat, 04 Feb 2023 00:46:18 +0000
Message-ID: <210149.r1283969478@nixpkgs.nixlore.dev>
In-Reply-To: <210149@nixpkgs.nixlore.dev>
References: <210149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210149#pullrequestreview-1283969478
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirm this PR fixes ninja for cross compilation. Tested with `.#pkgsCross.aarch64-multiplatform.ninja`. Ninja also builds fine. Changes look safe code-wise. I have not tested downstream in a comprehensive manner as it is staging (can't build fully). But LGTM.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
