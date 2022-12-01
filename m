From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Thu, 01 Dec 2022 03:54:40 +0000
Message-ID: <189078.rc1036666107@nixpkgs.nixlore.dev>
In-Reply-To: <189078.rc1036624648@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev> <189078.rc1036624648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#discussion_r1036666107
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16483,9 +16485,14 @@ with pkgs;
>  
>    bcc = callPackage ../os-specific/linux/bcc {
>      python = pkgs.python3;
> +    libbpf = libbpf_1;
> +    llvmPackages = pkgs.llvmPackages_14;

Thanks! rebased and force pushed.
