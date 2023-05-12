From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14}: Disable tests on RISC-V
Date: Fri, 12 May 2023 07:02:46 +0000
Message-ID: <211728.c1545272892@nixpkgs.nixlore.dev>
In-Reply-To: <211728@nixpkgs.nixlore.dev>
References: <211728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211728#issuecomment-1545272892
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which board was LLVM15 tested on? I tried to build LLVM on my visionfive2, and there is still one test failing (I don’t have a full build log at hand right now, but I’m pretty sure that was `PerfEventTest`). So maybe disable tests for LLVM15 too?
