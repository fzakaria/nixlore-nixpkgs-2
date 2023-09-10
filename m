From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tensorflow: 2.11.1 -> 2.13.0
Date: Sun, 10 Sep 2023 09:59:40 +0000
Message-ID: <254362.c1712770973@nixpkgs.nixlore.dev>
In-Reply-To: <254362@nixpkgs.nixlore.dev>
References: <254362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254362#issuecomment-1712770973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, I am facing this error:
```
ERROR: /build/source/tensorflow/tsl/profiler/utils/BUILD:88:11: Compiling tensorflow/tsl/profiler/utils/tf_op_utils.cc [for host] failed: undeclared inclusion(s) in rule '//tensorfw/
this rule is missing dependency declarations for the following files included by 'tensorflow/tsl/profiler/utils/tf_op_utils.cc':
  'external/com_google_absl/absl/types/optional.h'
  'external/com_google_absl/absl/utility/utility.h'
INFO: Elapsed time: 218.790s, Critical Path: 78.82s
INFO: 2555 processes: 634 internal, 1921 local.
```
