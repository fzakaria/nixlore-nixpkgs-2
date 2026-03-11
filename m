From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_rocm.llvm explore splitting the output
Date: Wed, 11 Mar 2026 15:53:34 +0000
Message-ID: <242401.c4040221941@nixpkgs.nixlore.dev>
In-Reply-To: <242401@nixpkgs.nixlore.dev>
References: <242401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242401#issuecomment-4040221941
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure size of `nix path-info -r -h --closure-size github:nixos/nixpkgs/master#rocmPackages.llvm.clang.out` is at 600MiB, static libs are moved to dev, unused parts of LLVM/Clang are disabled. I think this has been as minimized as can easily be done, so we can consider it as closed by #444860 which did that cleanup.
