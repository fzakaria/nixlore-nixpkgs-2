From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: native aarch64-darwin support
Date: Wed, 05 May 2021 02:41:37 +0000
Message-ID: <115235.c832375534@nixpkgs.nixlore.dev>
In-Reply-To: <115235@nixpkgs.nixlore.dev>
References: <115235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115235#issuecomment-832375534
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to use GCC 11 instead of GCC 10, which reduces the patch from 22.6MiB to 0.5MiB. I also dropped the thinning patch since @thefloweringash removed the need for it.

This PR depends on #121759, which is why I cherry-picked the commit from there.
