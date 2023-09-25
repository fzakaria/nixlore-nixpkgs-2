From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 25 Sep 2023 12:33:48 +0000
Message-ID: <255998.c1733623115@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1733623115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that some regression have been introduced in this PR because I can't build tensorflow: 
```
ERROR: /build/output/external/pybind11_protobuf/pybind11_protobuf/BUILD:81:11: Compiling pybind11_protobuf/check_unknown_fields.cc failed: (Exit 1): gcc failed: error executing comm>
In file included from external/pybind11_protobuf/pybind11_protobuf/check_unknown_fields.cc:1:
external/pybind11_protobuf/pybind11_protobuf/check_unknown_fields.h:7:10: fatal error: python/google/protobuf/proto_api.h: No such file or directory
    7 | #include "python/google/protobuf/proto_api.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
INFO: Elapsed time: 2944.074s, Critical Path: 997.12s
INFO: 9456 processes: 1068 internal, 8388 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```
