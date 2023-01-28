From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using the `llmvPkgs_15.stdenv` toolchain
Date: Sat, 28 Jan 2023 14:50:15 +0000
Message-ID: <213144.c1407414047@nixpkgs.nixlore.dev>
In-Reply-To: <213144@nixpkgs.nixlore.dev>
References: <213144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213144#issuecomment-1407414047
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that mkShell uses the default stdenv, which comes with a gcc toolchain. Use llvmPackages_15.stdenv.mkDerivation instead. About lld, I think you may have a look at pkgsLLVM (but maybe this has to do with libc++ vs libstdc++, I'm not sure).
