From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools-llvm: use cctools assembler on LLVM 11 and x86_64-darwin
Date: Mon, 10 Jul 2023 07:11:32 +0000
Message-ID: <242202.c1628370978@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202#issuecomment-1628370978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have still time for reviewing this; I believe it's possible to include in the current `staging-next` a bit later.

Given our situation, I made Hydra build only `aarch64-darwin` for now, as that will keep it busy by itself for quite some time.  And this PR does no rebuild on `aarch64-darwin`.
