From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:24:33 +0000
Message-ID: <244706.rc1272900956@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.4a1fa27d859d@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.4a1fa27d859d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272900956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -48,6 +48,7 @@ rec {
>      isRiscV64      = { cpu = { family = "riscv"; bits = 64; }; };
>      isRx           = { cpu = { family = "rx"; }; };
>      isSparc        = { cpu = { family = "sparc"; }; };
> +    isSparc64      = { cpu = { family = "sparc"; bits = 64; }; };

This is independently useful; could you please split it out in a separate PR?  I'll merge it.  I'm surprised we don't already have this.
