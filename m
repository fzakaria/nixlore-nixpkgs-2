From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [Backport release-22.11] llvmPackages_15: init at `15.0.7`
Date: Fri, 05 May 2023 23:51:19 +0000
Message-ID: <213092.c1536914449@nixpkgs.nixlore.dev>
In-Reply-To: <213092@nixpkgs.nixlore.dev>
References: <213092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213092#issuecomment-1536914449
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nobody noticed `libcxxrt` doesn't exist on 22.11? https://hydra.nixos.org/eval/1794564#tabs-errors:~:text=in%20job%20%E2%80%98nixpkgs.llvmPackages_15.libcxxClang.aarch64%2Dlinux%E2%80%99%3A%0Aerror%3A%20Function%20called%20without%20required%20argument%20%22libcxxrt%22%20at%20/nix/store/00d5ysz5ws1xpfv229m9ml6in7qlkz1b%2Dsource/pkgs/development/compilers/llvm/15/libcxx/default.nix%3A5%2C%20did%20you%20mean%20%22libcxx%22%3F
