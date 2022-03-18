From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: disable darwin incompatible test
Date: Fri, 18 Mar 2022 18:55:53 +0000
Message-ID: <164731.c1072708547@nixpkgs.nixlore.dev>
In-Reply-To: <164731@nixpkgs.nixlore.dev>
References: <164731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164731#issuecomment-1072708547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also this did not resolve #163535 for me on `aarch64-darwin` (still waiting to see if the build for `x86_64-darwin` succeeds, but I doubt it will from previous tests I've run with this fix applied.)

Interesting...

```
[11:55:11] jon@Jonathans-Mac-mini ~/projects/nixpkgs (fix-httplib2)
$ nix-build -A python3Packages.azure-core
/nix/store/k1xh7lygw6pkdfyi6apl3n2bk8bl7fa6-python3.9-azure-core-1.21.1
[11:55:28] jon@Jonathans-Mac-mini ~/projects/nixpkgs (fix-httplib2)
$ uname -a
Darwin Jonathans-Mac-mini.local 21.2.0 Darwin Kernel Version 21.2.0: Sun Nov 28 20:29:10 PST 2021; root:xnu-8019.61.5~1/RELEASE_ARM64_T8101 arm64
```
