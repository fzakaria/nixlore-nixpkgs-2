From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 10 Aug 2020 01:04:53 +0000
Message-ID: <91930.c671126007@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671126007
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MKL.jl modifies [sysimage](https://julialang.github.io/PackageCompiler.jl/dev/devdocs/sysimages_part_1/#.-Creating-the-sysimage-shared-library-from-the-object-file-1), which is in /nix/store

The installation instructions for MKL.jl do not seem to require root.  My guess is that it stores the modified sysimage somewhere in `~/.julia/`.  Am I wrong?
