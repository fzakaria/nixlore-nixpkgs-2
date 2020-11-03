From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.6.0 -> 1.7.0
Date: Tue, 03 Nov 2020 18:15:15 +0000
Message-ID: <102572.c721295552@nixpkgs.nixlore.dev>
In-Reply-To: <102572@nixpkgs.nixlore.dev>
References: <102572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102572#issuecomment-721295552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102572` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  1 package failed to build:

- mdds
```
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/pqsqvmdq3dchkxyvfvxzmwx4hh5kp4na-mdds-1.7.0
checking for a BSD-compatible install... /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether the C++ compiler works... no
configure: error: in `/private/tmp/nix-build-mdds-1.7.0.drv-0/mdds-1.7.0':
configure: error: C++ compiler cannot create executables
See `config.log' for more details
```
Already broken on master.
