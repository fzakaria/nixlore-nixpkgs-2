From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: Use prebuilt z3
Date: Tue, 06 Dec 2022 19:50:05 +0000
Message-ID: <204330.c1339924468@nixpkgs.nixlore.dev>
In-Reply-To: <204330@nixpkgs.nixlore.dev>
References: <204330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204330#issuecomment-1339924468
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails on `aarch64-darwin`:
```
/private/tmp/nix-build-isabelle-2022.drv-0/Isabelle2022/lib/scripts/isabelle-platform: line 26: sw_vers: command not found
*** I/O error: Cannot run program "/private/tmp/nix-build-isabelle-2022.drv-0/Isabelle2022/contrib/bash_process-1.3/platform_x86_64-darwin/bash_process": error=86, Bad CPU type in executable
```
