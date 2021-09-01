From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-embedded: make gcc multi-lib (arm32 + thumb)
Date: Wed, 01 Sep 2021 14:49:45 +0000
Message-ID: <111321.c910360443@nixpkgs.nixlore.dev>
In-Reply-To: <111321@nixpkgs.nixlore.dev>
References: <111321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111321#issuecomment-910360443
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you still plan to move this PR forward? In particular, did you figure out a way to set the library search path automatically instead of using environment variables to set it?

This change would also be useful for `riscv64-embedded` and `riscv32-embedded` (currently the compilers and libraries for those targets are built only for hard-float, but for embedded usage the soft-float version is likely to be needed).
