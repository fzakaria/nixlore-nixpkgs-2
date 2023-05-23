From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Tue, 23 May 2023 11:56:59 +0000
Message-ID: <232861.rc1202170896@nixpkgs.nixlore.dev>
In-Reply-To: <232861.patch.575a6908b99d@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev> <232861.patch.575a6908b99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#discussion_r1202170896
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -301,7 +309,10 @@ stdenv.mkDerivation ({
>        else "install"))
>    ];
>  
> -  postInstall = optionalString isModular ''
> +  postInstall = ''

Just there to assist debugging. This is covered by PR https://github.com/NixOS/nixpkgs/pull/232859
