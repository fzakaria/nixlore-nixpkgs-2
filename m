From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: allow custom package
Date: Sat, 07 Oct 2023 10:51:48 +0000
Message-ID: <259228.rc1349504085@nixpkgs.nixlore.dev>
In-Reply-To: <259228.rc1348759327@nixpkgs.nixlore.dev>
References: <259228@nixpkgs.nixlore.dev> <259228.rc1348759327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259228#discussion_r1349504085
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -53,6 +53,15 @@ in
>          '';
>        };
>  
> +      package = lib.mkOption {

Updated
