From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnustep.(base|gui): fix icu 68 compatibility
Date: Sun, 28 Feb 2021 18:34:19 +0000
Message-ID: <114667.c787499123@nixpkgs.nixlore.dev>
In-Reply-To: <114667@nixpkgs.nixlore.dev>
References: <114667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114667#issuecomment-787499123
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the result from @r-rmcgibbo, which for some reason crashed while trying to upload the comment

------------------------

Result of `nixpkgs-review pr 114667` at 71c43913 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- bookworm <https://gist.github.com/f35f6d9465b135d1e78a104ecc778829>
- gnustep.back <https://gist.github.com/1ec13d42b1c8c2d6c8edf8a9a7f7a6db>
- gnustep.gorm <https://gist.github.com/2b1c0997f82e912a06b87b45c1175d3f>
- gnustep.gui <https://gist.github.com/c0357ead1d19f72624fb7fd9987be5f2>
- gnustep.gworkspace <https://gist.github.com/7fb3577e7a17fcd2e81f223f3e6addf6>
- gnustep.projectcenter <https://gist.github.com/10dbfc1ec9b47a460a98225529288a3c>
- gnustep.system_preferences <https://gist.github.com/f0981e61fbfc6e2817535bda6d2a41fd>
- openvpn-auth-ldap <https://gist.github.com/8af9a964b455c1bfca1a79cfe6883f91>
- pikopixel <https://gist.github.com/bab187dbe42db21122cfb728a232e0f4>

  4 packages built:

- gnustep.base <https://gist.github.com/f481a22e6f68149699afdda2d7acc5d6>
- sogo <https://gist.github.com/454b0b30e6239a66b0fdc666fd4d743e>
- sope <https://gist.github.com/aaed09da6e861bf19e2ac43669dc8f9a>
- unar <https://gist.github.com/968e2d11a0a11f8c03ae1d7501b46b96>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnustep/base/default.nix:36:15:
```
   |
36 |   patches = [ ./fixup-paths.patch ];
   |               ^
```
