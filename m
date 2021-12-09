From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update modsecurity packages
Date: Thu, 09 Dec 2021 11:36:41 +0000
Message-ID: <149591.rc765705948@nixpkgs.nixlore.dev>
In-Reply-To: <149591.patch.8b37c4d5c4dc@nixpkgs.nixlore.dev>
References: <149591@nixpkgs.nixlore.dev> <149591.patch.8b37c4d5c4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149591#discussion_r765705948
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7718,6 +7718,8 @@ with pkgs;
>  
>    modsecurity_standalone = callPackage ../tools/security/modsecurity { };
>  
> +  modsecurity-csr = callPackage ../tools/security/modsecurity-csr { };

Typo in both the attr and the path. It's `crs`, not `csr`
