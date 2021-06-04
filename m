From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add vim-ultest
Date: Fri, 04 Jun 2021 04:21:23 +0000
Message-ID: <124694.c854347074@nixpkgs.nixlore.dev>
In-Reply-To: <124694@nixpkgs.nixlore.dev>
References: <124694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124694#issuecomment-854347074
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a ping that this PR introduced an error that was reverted in #125603. The source hash for vim-colorschemes was changed while the version stayed the same. nixpkgs-review was run by @SuperSandro2000 which caught the build failure, but the PR was still merged.
