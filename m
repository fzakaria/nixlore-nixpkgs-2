From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 12:41:34 +0000
Message-ID: <227914.rc1175226491@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1174986369@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1174986369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1175226491
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27360,6 +27360,8 @@ with pkgs;
>  
>    trust-dns = callPackage ../servers/dns/trust-dns { };
>  
> +  trusting-trust = recurseIntoAttrs (callPackage ../os-specific/linux/trusting-trust { });

Perhaps `tiny-bootstrap`, `minimal-bootstrap` or `stage-0-bootstrap`.
