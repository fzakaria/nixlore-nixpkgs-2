From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Tue, 13 Dec 2022 14:20:35 +0000
Message-ID: <201485.c1348671022@nixpkgs.nixlore.dev>
In-Reply-To: <201485@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#issuecomment-1348671022
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand this, so I just reverted the whole PR for now.  Otherwise `llvm_14` doesn't build on aarch64-linux &ndash; and thus (almost?) all `llvmPackages_14`, so this PR seems to lose its point.
