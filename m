From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{11,12,13,14}: remove stdenv override
Date: Fri, 25 Nov 2022 12:41:03 +0000
Message-ID: <184408.r1194385117@nixpkgs.nixlore.dev>
In-Reply-To: <184408@nixpkgs.nixlore.dev>
References: <184408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184408#pullrequestreview-1194385117
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see the override introduced in 0a8334d5a0097d without any comment on that; maybe @ggreif or @primeos recall why.

I checked some i686 builds and found no issues.  (`wine steam lutris-free` caused many i686 builds of various versions of llvm and clang)

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
