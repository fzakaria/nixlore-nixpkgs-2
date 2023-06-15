From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 15 Jun 2023 13:46:58 +0000
Message-ID: <227145.c1593104963@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1593104963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble building `jaxlib`:
```
ERROR: /build/output/external/tsl/tsl/protobuf/BUILD:67:17: Compiling external/tsl/tsl/protobuf/coordination_service.pb.cc failed: (Exit 1): gcc failed: error executing command (from target @tsl//tsl/protobuf:coordination_service_proto_cc_impl) /nix/store/frxg2hvacachpkv3ywdpmfl5pl2yg5y6-gcc-wrapper-12.3.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 ... (remaining 39 arguments skipped)
In file included from bazel-out/k8-opt/bin/external/tsl/tsl/protobuf/coordination_service.pb.cc:4:
bazel-out/k8-opt/bin/external/tsl/tsl/protobuf/coordination_service.pb.h:10:10: fatal error: google/protobuf/port_def.inc: No such file or directory
   10 | #include <google/protobuf/port_def.inc>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
Target //build:build_wheel failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 3.395s, Critical Path: 0.77s
INFO: 100 processes: 85 internal, 15 local.
```
