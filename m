From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 23:58:59 +0000
Message-ID: <175622.rc886218551@nixpkgs.nixlore.dev>
In-Reply-To: <175622.rc885892969@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev> <175622.rc885892969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#discussion_r886218551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15100,7 +15100,7 @@ with pkgs;
>  
>    bump = callPackage ../development/tools/github/bump { };
>  
> -  libbpf = callPackage ../os-specific/linux/libbpf { };
> +  libbpf = linuxPackages.libbpf;

Has it binary tools?
