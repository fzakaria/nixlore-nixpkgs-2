From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Tue, 02 Feb 2021 20:08:34 +0000
Message-ID: <105439.c771943962@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-771943962
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> ```
> builder for '/nix/store/8j2glkr3bwf5l2r4jwxn1xqpsr7a0hd1-envoy-1.16.2.drv' failed with exit code 1; last 10 log lines:
>   patching file test/extensions/quic_listeners/quiche/platform/spdy_platform_test.cc
>   patching file test/extensions/quic_listeners/quiche/test_proof_source.h
>   patching file test/extensions/quic_listeners/quiche/test_utils.h
>   applying patch /nix/store/jb1r2ja3b3j30a4jr73rfh0flg8vbicm-0002-Add-upb-patch-to-make-it-compile-under-GCC10.patch
>   patching file bazel/repositories.bzl
>   patching file bazel/upb2.patch
>   configuring
>   fixed output derivation was built for a different bazel version
>        got: bazel-3.3.1
>   expected: bazel-3.7.2
> ```

@SuperSandro2000 I've pushed a commit to address envoy too.
