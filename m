From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-16
Date: Thu, 18 Aug 2022 13:54:02 +0000
Message-ID: <186941.c1219523356@nixpkgs.nixlore.dev>
In-Reply-To: <186941@nixpkgs.nixlore.dev>
References: <186941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186941#issuecomment-1219523356
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgccjit` fails during install:

```
make[1]: Leaving directory '/build/build'
/nix/store/zm90lg93qmzbvld6jdk00ny9nwn7nm2r-builder.sh: line 261: type: install_name_tool: not found
post-installation fixup
/nix/store/l29cpaj3l5wp8yr6gvmgccb9rdddv80p-libgccjit-11.3.0 /build/build
/build/build
/nix/store/1y9r8l6ksdcx1n6360vk8bvssipmpcq0-bootstrap-stage3-stdenv-linux/setup: line 106: pushd: no other directory
```

https://hydra.nixos.org/build/187702907/nixlog/1
