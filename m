From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: groundwork to enable LLVM/LTO builds
Date: Sat, 10 Jul 2021 18:40:41 +0000
Message-ID: <129806.c877684500@nixpkgs.nixlore.dev>
In-Reply-To: <129806@nixpkgs.nixlore.dev>
References: <129806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129806#issuecomment-877684500
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lovesegfault This may be somewhat unrelated to the PR, but you mentioned trying to compile the kernel with LLVM, so I wanted to share it.
> 
> I also tried to get the kernel to compile with LLVM, because of LTO support.
> There's an overlay for this in my nixos-config, if you want to take a look: https://github.com/samuelgrf/nixos-config/tree/linux-zen-clang-lto, the related files are inside `overlays/linux_zen` & `overlays/linuxPackages_zen`.
> 
> Just be aware that it is unfinished, even though the Zen kernel builds fine with LLVM LTO, it unfortunately doesn't boot.
> In the last commit I tried to apply the same overlay to Linux 5.13, but builds fail with linking errors.
> Also, some of the options set inside `structuredExtraConfig` are unrelated to building with LLVM, I just like to enable them in my kernel builds for better performance.

Ah, that is extremely helpful! I have been hacking on this myself :)

Are you on the NixOS Matrix? I'd love to chat more, maybe we can get this working & upstreamed.
