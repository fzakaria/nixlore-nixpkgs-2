From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 03 Jul 2023 15:28:45 +0000
Message-ID: <238777.c1618661624@nixpkgs.nixlore.dev>
In-Reply-To: <238777@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#issuecomment-1618661624
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should add `broken = isKernelOlderThan63` in the esdm package otherwise you will create a lot of spurious failed compilations for kernel modules.

Not sure if i understood correctly. I have changed it now (by adding the line `broken = versionOlder kernel.version "6.3";` in the meta field) in the default.nix of esdm_es (pkgs/os-specific/linux/esdm_es/default.nix).
