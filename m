From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.7.2 -> 5.8.1
Date: Thu, 01 Oct 2020 18:20:35 +0000
Message-ID: <98485.c702314193@nixpkgs.nixlore.dev>
In-Reply-To: <98485@nixpkgs.nixlore.dev>
References: <98485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98485#issuecomment-702314193
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff looks good to me, but it would be nice if the commit could be split. I assume that the gmp/mpfr dependencies and gnum4 removal come with the update. But it would be nice to put the BLAS-related changes in a separate commit to make it easier to inspect the history in the future.

Also, I am not very familiar with this derivation and it has a lot of reverse-dependencies, so it's probably better if @jtojnar or @ttuegel reviewed this PR.
