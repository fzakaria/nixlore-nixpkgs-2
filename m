From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Thu, 06 Oct 2022 11:00:30 +0000
Message-ID: <189977.rc988891741@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.da15d44729ab@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.da15d44729ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r988891741
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/foundation/default.nix b/pkgs/development/compilers/swift/foundation/default.nix
> @@ -0,0 +1,60 @@
> +{ lib

How does this relate to `pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix`? Can we maybe update that instead?
