From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: Fix the build on AArch64
Date: Wed, 29 Sep 2021 05:31:11 +0000
Message-ID: <136574.c929848897@nixpkgs.nixlore.dev>
In-Reply-To: <136574@nixpkgs.nixlore.dev>
References: <136574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136574#issuecomment-929848897
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem to fail at random points (`CodeGen/ARM/vararg_no_start.ll`, `CodeGen/AMDGPU/add_i1.ll`, `CodeGen/ARM/vararg_no_start.ll`) with the above message, so I'm assuming that's unrelated to the build (maybe it's caused by running in binfmt?).

So the build is probably fine, I just can't verify it. @primeos Can you pick this back up from here?
