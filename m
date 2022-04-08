From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] grpc: override abseil to use same std=c++14 version
Date: Fri, 08 Apr 2022 16:42:46 +0000
Message-ID: <167129.c1093077248@nixpkgs.nixlore.dev>
In-Reply-To: <167129@nixpkgs.nixlore.dev>
References: <167129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167129#issuecomment-1093077248
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this PR is to address `x86_64-linux` `gcc: gcc_10 → gcc_11` breakage that llvm issue seems to be unrelated, though currently present on staging.

Have no way to help since on the platform I am on doesn't have that issue: `pkgsLLVM.grpc on x86_64-linux — Success`

https://github.com/NixOS/nixpkgs/pull/167129/checks?check_run_id=5886474017
