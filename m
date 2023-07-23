From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coredns add plugins
Date: Sun, 23 Jul 2023 09:24:26 +0000
Message-ID: <205649.c1646791506@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649#issuecomment-1646791506
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial `go-modules` derivation fails to build for me (in `installPhase`) with `mv: target directory 'vendor': No such file or directory`.

It works if I add `go mod vendor` to the end of `modBuildPhase`.
