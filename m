From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue for `llvmPackages_15` changes
Date: Sat, 29 Apr 2023 08:51:52 +0000
Message-ID: <213033.c1528723370@nixpkgs.nixlore.dev>
In-Reply-To: <213033@nixpkgs.nixlore.dev>
References: <213033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213033#issuecomment-1528723370
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`llvmPackages_15.llvm` is currently [broken](https://hydra.armv7l.xyz/build/6935) on armv7l-linux: the test suite fails due to `MemoryError`.
It's really hard to bisect the exact cause of this `MemoryError` issue, if anyone has any ideas, please share.~~

EDIT: looks like it's the issue with my build machine
