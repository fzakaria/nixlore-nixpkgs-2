From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.delta: 0.1.1 -> 0.2.0
Date: Thu, 02 Jul 2020 04:30:40 +0000
Message-ID: <91977.rc448742333@nixpkgs.nixlore.dev>
In-Reply-To: <91977.patch.26c7b538cc9d@nixpkgs.nixlore.dev>
References: <91977@nixpkgs.nixlore.dev> <91977.patch.26c7b538cc9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91977#discussion_r448742333
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/delta/default.nix b/pkgs/applications/version-management/git-and-tools/delta/default.nix
> @@ -1,32 +1,44 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "1b5ap468d0gvgwkx6wqxvayzda2xw95lymd0kl38nq1fc0ica6hk";
> +    sha256 = "15c7rsmiinnpxh12520jz3wr0j86vgzjq1ss5pf30fa7lcgicb32";
>    };
>  
>    LLVM_CONFIG_PATH = "${llvmPackages.llvm}/bin/llvm-config";
>    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";

I think we can remove these
