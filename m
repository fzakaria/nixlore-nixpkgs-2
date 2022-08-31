From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aws-sdk-cpp:_unpin_i686_instead_remove_failing_?= =?utf-8?q?test_and_mark_broken_w=E2=80=A6?=
Date: Wed, 31 Aug 2022 07:39:20 +0000
Message-ID: <188983.c1232577099@nixpkgs.nixlore.dev>
In-Reply-To: <188983@nixpkgs.nixlore.dev>
References: <188983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188983#issuecomment-1232577099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When doing the pinning, I think I got confused by the fact that the top-level attribute `aws-sdk-cpp` is unused in nixpkgs and instead `nix` depends on a overridden version that is not exposed :-/

EDIT: actually, `aws-skd-cpp` attribute is used as-is by `arrow-cpp` (on some platforms).
