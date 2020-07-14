From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Tue, 14 Jul 2020 11:53:11 +0000
Message-ID: <93024.c658136769@nixpkgs.nixlore.dev>
In-Reply-To: <93024@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#issuecomment-658136769
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests succeeded on ofborg x86_64-linux, and failed on aarch64 due to another unrelated error/flakyness:

```
 --- Error --- nix-build
error: --- SysError --- nix-daemon
```
