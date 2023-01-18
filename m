From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.bintools-unwrapped: add missing symlinks
Date: Wed, 18 Jan 2023 01:22:45 +0000
Message-ID: <211161.c1386329031@nixpkgs.nixlore.dev>
In-Reply-To: <211161@nixpkgs.nixlore.dev>
References: <211161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211161#issuecomment-1386329031
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What made you decide against LLVM_INSTALL_BINUTILS_SYMLINKS?

I presume the LLVM rebuild required? Though I think that may be better long-term if that's the only reason. (We do symlink other things manually even before this, though? IDK.)
