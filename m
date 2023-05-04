From: "nedwill" <nedwill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Thu, 04 May 2023 21:29:02 +0000
Message-ID: <223282.c1535437701@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1535437701
X-GitHub-Login: nedwill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this error today for a C codebase using atomics. The header that I expect to be included in my toolchain is located at `/nix/store/[hash]-clang-16.0.1-lib/lib/clang/16/include/stdatomic.h` on my system. I'm also debugging this under the assumption that I have a config problem (using nixpkgs_cc_configure with Bazel), but just sharing since I was surprised to see someone else run into this.
