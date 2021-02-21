From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falcon: 2013-09-19 -> unstable-2018-10-23
Date: Sun, 21 Feb 2021 13:25:52 +0000
Message-ID: <108040.c782857951@nixpkgs.nixlore.dev>
In-Reply-To: <108040@nixpkgs.nixlore.dev>
References: <108040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108040#issuecomment-782857951
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on x86_64-linux - https://logs.nix.ci/?key=nixos/nixpkgs.108040&attempt_id=878676a0-3d64-47d4-98a7-534a4839741c

```
/build/source/engine/stringstream.cpp:204:13: error: narrowing conversion of '-1' from 'int' to 'long long unsigned int' [https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing]
  204 |       case -1: description = "Out of Memory"; return true;
```
