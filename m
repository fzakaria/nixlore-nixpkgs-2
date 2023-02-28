From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages*.clang_manpages: drop the sphinx `find_package` patch
Date: Tue, 28 Feb 2023 11:04:38 +0000
Message-ID: <218640.c1447984465@nixpkgs.nixlore.dev>
In-Reply-To: <218640@nixpkgs.nixlore.dev>
References: <218640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218640#issuecomment-1447984465
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to try the OfBorg build one more time because it looks like we hit a [Nix race condition](https://github.com/NixOS/nix/issues/6572) in [the aarch64-darwin build](https://logs.nix.ci/?attempt_id=38e50db3-854e-4783-9f5a-f5dce2f98a97&key=nixos%2Fnixpkgs.218640):

@OfBorg build llvmPackages_5.clang-manpages, llvmPackages_6.clang-manpages, llvmPackages_7.clang-manpages, llvmPackages_8.clang-manpages, llvmPackages_9.clang-manpages, llvmPackages_10.clang-manpages, llvmPackages_11.clang-manpages, llvmPackages_12.clang-manpages, llvmPackages_13.clang-manpages, llvmPackages_14.clang-manpages, llvmPackages_git.clang-manpages
