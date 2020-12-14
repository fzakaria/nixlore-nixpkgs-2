From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [staging] wafHook: Don't wrap Python 2
Date: Mon, 14 Dec 2020 08:03:16 +0000
Message-ID: <106533.c744255464@nixpkgs.nixlore.dev>
In-Reply-To: <106533@nixpkgs.nixlore.dev>
References: <106533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106533#issuecomment-744255464
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still builds failing but this seems unrelated to this PR.
Example of a randomly failing build:
```
builder for '/nix/store/zh0p4ifn3s3wx48vcyfpvp9kak2ana39-lincity-ng-2.9beta.20170715.drv' failed with exit code 134; last 10 log lines:
  config.status: creating Jamconfig
  config.status: creating config.h
  config.status: executing Jamfile commands
  configure:

  Notice: This project uses jam (and not make) as build tool.

  building
  *** stack smashing detected ***: terminated
  /nix/store/7d2w3lafm8cla7n6ii5jskhsnqg4zv3a-stdenv-linux/setup: line 1310:  1760 Aborted                 (core dumped) AR='ar r' jam -j $NIX_BUILD_CORES
```
