From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Wed, 21 Dec 2022 12:50:08 +0000
Message-ID: <204125.c1361274716@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1361274716
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this PR works with LLVM14 for x86_64 and i686, for the same GPUs we already support, from 22.3.0 tag to the latest commit in the  `release_22.3` branch.

Let's merge this one as it is, we can draft a PR for LLVM 15 (for newer GPUs) and maybe another that enhances the rust-toolchain.
