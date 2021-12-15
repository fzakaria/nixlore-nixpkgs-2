From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_13.clang: revert D100879 and re-enable jemalloc for firefox
Date: Wed, 15 Dec 2021 13:07:08 +0000
Message-ID: <148107.r832792394@nixpkgs.nixlore.dev>
In-Reply-To: <148107@nixpkgs.nixlore.dev>
References: <148107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148107#pullrequestreview-832792394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm running firefox and thunderbird with this now.  The RAM consumption difference is probably practically significant.

The rebuild amount isn't that large, let's at least compromise with `staging-next`.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
