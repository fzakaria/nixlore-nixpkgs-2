From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Thu, 28 Apr 2022 07:22:38 +0000
Message-ID: <165020.rc860565515@nixpkgs.nixlore.dev>
In-Reply-To: <165020.rc830707602@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.rc830707602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r860565515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -490,8 +490,8 @@ rec {
>    };
>  
>    # can execute on 32bit chip
> -  gcc_mips32r2_o32 = { gcc = { arch = "mips32r2"; abi = "o32"; }; };
> -  gcc_mips32r6_o32 = { gcc = { arch = "mips32r6"; abi = "o32"; }; };
> +  gcc_mips32r2_o32 = { gcc = { arch = "mips32r2"; }; };
> +  gcc_mips32r6_o32 = { gcc = { arch = "mips32r6"; }; };

See #170736
