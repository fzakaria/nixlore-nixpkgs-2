From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin: clear up
Date: Wed, 12 Apr 2023 05:57:08 +0000
Message-ID: <225838.c1504699835@nixpkgs.nixlore.dev>
In-Reply-To: <225838@nixpkgs.nixlore.dev>
References: <225838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225838#issuecomment-1504699835
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure in dde-api:
```
error: builder for '/nix/store/v17cb4mavyv59rclfrnlqz2jaf4jwf1m-dde-api-5.5.32.drv' failed with exit code 127;
       last 10 log lines:
       > qtPreHook
       > unpacking sources
       > unpacking source archive /nix/store/vy14wp368gcv2cx0zs0fip4gzb0fpcv6-source
       > source root is source
       > patching sources
       > applying patch /nix/store/ml0jzwk8swc63blrspfvnb1jk244v72q-0001-fix-PATH-for-NixOS.patch
       > patching file device/main.go
       > patching file locale-helper/main.go
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 129: --replace: command not found
```
