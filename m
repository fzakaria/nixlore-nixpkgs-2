From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zchaff: 2004.5.13 -> 2007.3.12, fix coqPackages.smtcoq
Date: Tue, 19 Jul 2022 19:08:17 +0000
Message-ID: <176321.c1189453990@nixpkgs.nixlore.dev>
In-Reply-To: <176321@nixpkgs.nixlore.dev>
References: <176321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176321#issuecomment-1189453990
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log: https://logs.nix.ci/?key=nixos/nixpkgs.176321&attempt_id=8e4aeff7-185e-4627-935c-57dc6bc02ce9

>   254 |     max(const _Tp& __a, const _Tp& __b)
      |     ^~~
/nix/store/zs6hnk47hcrrcrd885d66xmhlvp05jxm-gcc-11.3.0/include/c++/11.3.0/bits/stl_algobase.h:254:5: note:   template argument deduction/substitution failed:
../../../../../src/util/regexp.cpp:422:42: note:   candidate expects 2 arguments, 0 provided
