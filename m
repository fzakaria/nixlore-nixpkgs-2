From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet-cli: 0.5.0 -> metal-cli 0.6.0
Date: Mon, 25 Oct 2021 22:49:29 +0000
Message-ID: <142878.rc736020999@nixpkgs.nixlore.dev>
In-Reply-To: <142878.rc735884944@nixpkgs.nixlore.dev>
References: <142878@nixpkgs.nixlore.dev> <142878.rc735884944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142878#discussion_r736020999
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27146,7 +27146,7 @@ with pkgs;
>  
>    packet-sd = callPackage ../development/tools/packet-sd { };
>  
> -  packet-cli = callPackage ../development/tools/packet-cli { };
> +  metal-cli = callPackage ../development/tools/metal-cli { };

Good point. Done.
