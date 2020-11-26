From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building tensorflow-gpu
Date: Thu, 26 Nov 2020 22:09:48 +0000
Message-ID: <104801.c734493075@nixpkgs.nixlore.dev>
In-Reply-To: <104801@nixpkgs.nixlore.dev>
References: <104801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104801#issuecomment-734493075
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem when trying to build `python36Packages.dm-sonnet` which depends on tensorflow:
```
ERROR: /build/output/external/hwloc/BUILD.bazel:229:1: C++ compilation of rule '@hwloc//:hwloc' failed (Exit 1)
[4,944 / 5,456] 7 actions running
    Compiling tensorflow/core/util/batch_util.cc [for host]; 24s local
    Compiling .../core/framework/graph_to_functiondef.cc [for host]; 4s local
    Compiling tensorflow/core/framework/dataset.cc [for host]; 2s local
    Compiling .../core/common_runtime/bfc_allocator.cc [for host]; 0s local
    Compiling tensorflow/core/framework/collective.cc [for host]; 0s local
    Compiling .../core/common_runtime/allocator_retry.cc [for host]; 0s local
    Compiling external/hwloc/hwloc/topology-linux.c [for host]; 0s local
external/hwloc/hwloc/topology.c:45:10: fatal error: sys/sysctl.h: No such file or directory
   45 | #include <sys/sysctl.h>
      |          ^~~~~~~~~~~~~~
compilation terminated.
```
