From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages: use findutils from buildPackages in hooks
Date: Mon, 12 Sep 2022 11:06:47 +0000
Message-ID: <189603.c1243577292@nixpkgs.nixlore.dev>
In-Reply-To: <189603@nixpkgs.nixlore.dev>
References: <189603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189603#issuecomment-1243577292
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python namespaces hook is broken without this. Try `pkgsCross.aarch64-multiplatform.python3.pkgs.jaraco_stream`:
```
       > /nix/store/f4hyzz5crxafywc4m1xzzmnn7akynw73-python-namespaces-hook.sh/nix-support/setup-hook: line 35: /nix/store/fvg384csmrynjf8vww44ga65fnxkvf8w-findutils-aarch64-unknown-linux-gnu-4.9.0/bin/find: cannot execute binary file: Exec format error
```
