From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.35.0 -> 1.36.1
Date: Sun, 28 Feb 2021 03:49:26 +0000
Message-ID: <114611.c787300565@nixpkgs.nixlore.dev>
In-Reply-To: <114611@nixpkgs.nixlore.dev>
References: <114611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114611#issuecomment-787300565
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this makes `or-tools` fail with ``/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld: /nix/store/wv2mvvxpi6ic18j93vhbqgglffw0raqh-abseil-cpp-20200923.3/lib/libabsl_status.a(status.cc.o):(.rodata+0xc0): multiple definition of `absl::lts_2020_09_23::Status::kMovedFromString'; objs/lp_data/mps_reader.o:(.rodata._ZN4absl14lts_2020_09_236Status16kMovedFromStringE[_ZN4absl14lts_2020_09_236Status16kMovedFromStringE]+0x0): first defined here``.
