From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Fri, 25 Aug 2023 11:10:29 +0000
Message-ID: <251159.c1693191513@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-1693191513
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kernel lockdown cannot be enabled otherwise it will make the kernels unreproducible, I believe this is documented somewhere, but I cannot find the issue right now.

Probably https://github.com/NixOS/nixpkgs/blob/febf8334aadeb281f1b76461be26d78d3c5914e6/pkgs/os-specific/linux/kernel/manual-config.nix#L126-L129
