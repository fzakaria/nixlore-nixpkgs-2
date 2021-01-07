From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Thu, 07 Jan 2021 19:14:17 +0000
Message-ID: <108610.c756322027@nixpkgs.nixlore.dev>
In-Reply-To: <108610@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#issuecomment-756322027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108610` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.slither-analyzer: log was empty
- slither-analyzer: log was empty
- (python38Packages.slither-analyzer): log was empty
- python39Packages.slither-analyzer: log was empty

3 packages built:

- python37Packages.crytic-compile
- python38Packages.crytic-compile
- python39Packages.crytic-compile
```
/tmp/nix-build-solc-0.7.4.drv-0/source/libsmtutil/CVC4Interface.cpp: In member function 'CVC4::Expr solidity::smtutil::CVC4Interface::toCVC4Expr(const solidity::smtutil::Expression&)':    /tmp/nix-build-solc-0.7.4.drv-0/source/libsmtutil/CVC4Interface.cpp:237:52: error: call of overloaded 'BitVector(int, size_t)' is ambiguous                                                   237 |      m_context.mkConst(CVC4::BitVector(1, size_t(0)))                                                                                                                                     |                                                    ^                                                                                                                                In file included from /nix/store/zhk68mhnl3h2yw9dxmx3z68d0y9mxnnb-cvc4-1.8/include/cvc4/expr/expr.h:61,                                                                                                      from /nix/store/zhk68mhnl3h2yw9dxmx3z68d0y9mxnnb-cvc4-1.8/include/cvc4/expr/datatype.h:37,                                                                                                  from /nix/store/zhk68mhnl3h2yw9dxmx3z68d0y9mxnnb-cvc4-1.8/include/cvc4/cvc4.h:23,                                                                                                           from /tmp/nix-build-solc-0.7.4.drv-0/source/libsmtutil/CVC4Interface.h:31,                                                                                                                  from /tmp/nix-build-solc-0.7.4.drv-0/source/libsmtutil/CVC4Interface.cpp:19:
```
![image](https://user-images.githubusercontent.com/7258858/103942933-7d28b800-5131-11eb-9791-0d346dddec0c.png)
