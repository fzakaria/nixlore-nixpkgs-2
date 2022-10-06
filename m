From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Thu, 06 Oct 2022 11:02:35 +0000
Message-ID: <189977.rc988893441@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.813c58dab17b@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.813c58dab17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r988893441
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/libdispatch/default.nix b/pkgs/development/compilers/swift/libdispatch/default.nix
> @@ -0,0 +1,46 @@
> +{ lib

Any implications of this version differing from the one provided in `pkgs/os-specific/darwin/apple-source-releases`?
