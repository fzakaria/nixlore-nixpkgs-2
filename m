From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] llvmPackages_{13,git}.clang: build clang-tools-extra
Date: Sun, 21 Nov 2021 00:42:56 +0000
Message-ID: <146814.c974733337@nixpkgs.nixlore.dev>
In-Reply-To: <146814@nixpkgs.nixlore.dev>
References: <146814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146814#issuecomment-974733337
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvmPackages_{13,git}.clang both build on x86_64-linux and clang-tools's clangd is working now. Both have broken dependencies on x86_64-darwin, so I wasn't able to test there.
