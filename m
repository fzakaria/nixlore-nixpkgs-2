From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gccForLibs` can be updated for `llvmPackages_X.stdenv` for `i686Linux`
Date: Sun, 21 Nov 2021 19:50:10 +0000
Message-ID: <146865.c974883371@nixpkgs.nixlore.dev>
In-Reply-To: <146865@nixpkgs.nixlore.dev>
References: <146865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146865#issuecomment-974883371
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, I think this one may interest you as you worked hard on refactoring the bootstrap and cross-compiling architecture. Would it make sense to remove https://github.com/NixOS/nixpkgs/blob/3766a8f7f41158ac37595466b8d58d4f3d7c39dc/pkgs/top-level/all-packages.nix#L13079-L13088 altogether ? or maybe keep only gcc6 for very old clang ?
