From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Fri, 09 Jul 2021 19:17:33 +0000
Message-ID: <129289.r703330823@nixpkgs.nixlore.dev>
In-Reply-To: <129289@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#pullrequestreview-703330823
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, although I haven't tried building anything with these changes. I'll try building the default compiler and I guess we'll check for extra regressions via the normal `haskell-updates` workflow.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
