From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {indent,chayang}: Use depsBuildBuild instead of pkgsBuildBuild
Date: Tue, 10 Oct 2023 09:16:19 +0000
Message-ID: <260175.c1754790261@nixpkgs.nixlore.dev>
In-Reply-To: <260175@nixpkgs.nixlore.dev>
References: <260175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260175#issuecomment-1754790261
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked both, and they do need `*BuildBuild`. `chayang` error was above, `indent` one:

```
make[2]: Entering directory '/build/indent-2.2.12/man'
gcc -o texinfo2man ./texinfo2man.c
/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash: line 1: gcc: command not found
```
