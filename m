From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: drop include-fixed/bits/statx.h
Date: Tue, 11 Apr 2023 17:45:42 +0000
Message-ID: <225595.r1379796940@nixpkgs.nixlore.dev>
In-Reply-To: <225595@nixpkgs.nixlore.dev>
References: <225595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225595#pullrequestreview-1379796940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you so much for tracking this down, @trofi!

I confirmed this fixes `pkgsCross.armv7l-hf-multiplatform.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.xz`.

I have a few other builds running to make sure this doesn't cause problems anywhere else but I doubt that will happen.

Reviewed-by: ghost <ghost@users.noreply.github.com>
