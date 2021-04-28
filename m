From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 28 Apr 2021 23:04:02 +0000
Message-ID: <117881.c828835929@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828835929
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the test suite on julia_15 on AWS, and it has the same BLAS errors as always. But that's no fault of this PR and I think we've made @ninjin suffer enough here already. I propose we
1. Merge this PR in its current state.
2. I'll open an issue for BLAS related failures. We can address that issue by either finding a fix, or by adding the test suite to the build process and marking the 1.5 version as broken for the time being.
3. @ninjn can submit a PR for the patched 1.6 version. I tested out his derivation and it seems to work great! It doesn't have any of the BLAS related failures that I've found in 1.5 so it really is set to go.
