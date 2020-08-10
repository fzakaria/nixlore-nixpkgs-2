From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 10 Aug 2020 00:39:22 +0000
Message-ID: <91930.c671122089@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671122089
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand binary builder, that all happens in userspace, but MKL.jl modifies [sysimage](https://julialang.github.io/PackageCompiler.jl/dev/devdocs/sysimages_part_1/#.-Creating-the-sysimage-shared-library-from-the-object-file-1), which is in /nix/store
