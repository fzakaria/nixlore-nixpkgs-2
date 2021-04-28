From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Wed, 28 Apr 2021 04:06:39 +0000
Message-ID: <111487.c828127147@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-828127147
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://reviews.llvm.org/D99484 is now approved, and I'm confident after some finishing touches it will be ready to land soon making this sustainable.

I also rebased this, adding support for LLVM 12 and ensuring everything worked on Linux, and most things on Darwin. (Some LLDBs and vs 12 compiler-rt have issues on Darwin, that's all.)

Anyone want to give this final review? Hoping to merge it soon to make sure it gracefully makes NixOS 21.05.
