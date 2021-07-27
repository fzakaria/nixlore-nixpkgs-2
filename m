From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Tue, 27 Jul 2021 14:13:04 +0000
Message-ID: <131653.c887548184@nixpkgs.nixlore.dev>
In-Reply-To: <131653@nixpkgs.nixlore.dev>
References: <131653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131653#issuecomment-887548184
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM
```ShellSession
$ nix build .#pkgsCross.aarch64-multiplatform.libgpgerror
```
