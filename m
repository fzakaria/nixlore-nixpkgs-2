From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_13.compiler-rt: fails to build on aarch64 with /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_aarch64/include/c++/v1/__config:1065:41: error: a destructor cannot be 'constexpr'
Date: Mon, 04 Oct 2021 06:37:29 +0000
Message-ID: <140441.c933188843@nixpkgs.nixlore.dev>
In-Reply-To: <140441@nixpkgs.nixlore.dev>
References: <140441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140441#issuecomment-933188843
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible workaround is to disable building the libfuzzer, I'll check that now.
