From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Thu, 19 Jan 2023 07:38:31 +0000
Message-ID: <194634.c1396555301@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1396555301
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was struggling to build `llvmPackages_15` with `15.0.7` to use as my `stdenv`. Is there an easy way to do that?

I've tried various combinations of `llvmPackages_15.override` with `gitRelease`, `officialRelease`, and `monorepoSrc` without any luck. Any suggestions?

I appreciate the refactoring you've done here and hope to be able to easily build LLVM (including wrapping `bintools`, providing everything necessary to use it as a `stdenv`, etc.) from arbitrary commits.
