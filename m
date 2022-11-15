From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 15:22:10 +0000
Message-ID: <189977.rc1022928440@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc988893441@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc988893441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022928440
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/libdispatch/default.nix b/pkgs/development/compilers/swift/libdispatch/default.nix
> @@ -0,0 +1,46 @@
> +{ lib

That appears to be unused: https://github.com/NixOS/nixpkgs/blob/b2444828a1a6682a3976d8ab9758b26bca9a7592/pkgs/top-level/darwin-packages.nix#L197-L198

A separate attribute `swift-corelibs-libdispatch` already existed. That's this derivation. I simply moved it and enabled the Swift support.
