From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_15 (and others)
Date: Tue, 12 Nov 2024 18:04:31 +0000
Message-ID: <260304.c2471227360@nixpkgs.nixlore.dev>
In-Reply-To: <260304@nixpkgs.nixlore.dev>
References: <260304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260304#issuecomment-2471227360
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the broken package, maybe there is a fix we can send to the Debian package maintainer?

Since the debian nix package version `2.17.1+dfsg-1` (12 Oct 2023), sandbox mode can be enabled, and think it should fix this llvm build error.
