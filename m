From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] v8: fix darwin build
Date: Sun, 11 Sep 2022 14:08:12 +0000
Message-ID: <190734.c1242973006@nixpkgs.nixlore.dev>
In-Reply-To: <190734@nixpkgs.nixlore.dev>
References: <190734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190734#issuecomment-1242973006
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on macos 10.15:

```
FAILED: obj/torque_generated_definitions/promise-all-tq.o 
../../../../../../nix/store/z4qinbcbnccl30mbanfra5b7rmdbbcf3-llvmCcAndBintools/bin/clang++ -MMD -MF obj/torque_generated_definitions/promise-all-tq.o.d -D_LIBCPP_HAS_NO_ALIGNED_ALLOCATION -DCR_XCODE_VERSION=0941 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -D_DEBUG -DDYNA
/nix/store/zhb1b88lw5qxhk50f75dgfwwh5m0cg7i-bash-5.1-p16/bin/bash: ../../../../../../nix/store/z4qinbcbnccl30mbanfra5b7rmdbbcf3-llvmCcAndBintools/bin/clang++: No such file or directory
```
