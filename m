From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: don't build shared libs
Date: Mon, 21 Mar 2022 10:16:14 +0000
Message-ID: <163698.r915505778@nixpkgs.nixlore.dev>
In-Reply-To: <163698@nixpkgs.nixlore.dev>
References: <163698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163698#pullrequestreview-915505778
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have tested that ROCm works after this and that processes can have both OpenGL and ROCm running simultaneously.  This fixes a long-standing bug.

Reviewed-by: athas <athas@users.noreply.github.com>
