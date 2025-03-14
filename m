From: "cillynder" <cillynder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Fri, 14 Mar 2025 13:44:33 +0000
Message-ID: <242244.c2724753807@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-2724753807
X-GitHub-Login: cillynder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#344665 should have already included the workaround for this issue by using the unwrapped linker when building with LLVM. I can get the kernel to build without having to unset the dynamic linker; doing so would make the build segfault very early on.. I'm not quite sure why, but I digress.
