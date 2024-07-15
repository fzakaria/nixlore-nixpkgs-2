From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: init at 0.5.0
Date: Mon, 15 Jul 2024 11:57:09 +0000
Message-ID: <257737.rc1677708414@nixpkgs.nixlore.dev>
In-Reply-To: <257737.patch.4fe9281b3142@nixpkgs.nixlore.dev>
References: <257737@nixpkgs.nixlore.dev> <257737.patch.4fe9281b3142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257737#discussion_r1677708414
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16826,6 +16826,8 @@ with pkgs;
>  
>    nextpnr = callPackage ../development/compilers/nextpnr { };
>  
> +  nextpnr-xilinx = callPackage ../development/compilers/nextpnr-xilinx { };

Please move `pkgs/development/compilers/nextpnr-xilinx/default.nix` to `pkgs/by-name/ne/nextpnr-xilinx/package.nix` and drop this line, thanks!
