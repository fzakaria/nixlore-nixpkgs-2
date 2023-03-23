From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxychains: add package option
Date: Thu, 23 Mar 2023 18:27:43 +0000
Message-ID: <222667.rc1146650864@nixpkgs.nixlore.dev>
In-Reply-To: <222667.patch.46344c77b3d3@nixpkgs.nixlore.dev>
References: <222667@nixpkgs.nixlore.dev> <222667.patch.46344c77b3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222667#discussion_r1146650864
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
> @@ -51,6 +51,16 @@ in {
>  
>        enable = mkEnableOption (lib.mdDoc "installing proxychains configuration");
>  
> +      package = mkOption {

FYI, mkPackageOption
