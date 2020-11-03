From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 03 Nov 2020 17:22:21 +0000
Message-ID: <101786.c721268124@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-721268124
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prebuilt LLVM binaries could be used, but we would need to get [`depot_tools`](https://chromium.googlesource.com/chromium/src/+/master/docs/linux/build_instructions.md#Install) and [`gclient runhooks`](https://chromium.googlesource.com/chromium/src/+/master/docs/linux/build_instructions.md#Run-the-hooks) working. Or better yet, package the [LLVM revisions that Chromium distributes](https://chromium.googlesource.com/chromium/src/+/master/docs/updating_clang.md) that way we don't rely on unverified binaries.
