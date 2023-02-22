From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Wed, 22 Feb 2023 07:12:45 +0000
Message-ID: <214384.rc1113916541@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1101657738@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1101657738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1113916541
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -1,46 +1,48 @@
> [...]
>    pname = "libgovirt";
> -  version = "0.3.8";
> +  version = "0.3.9";
>  
>    outputs = [ "out" "dev" ];
>  
> -  src = fetchurl {
> +  src = fetchzip {

For reference: See https://discourse.nixos.org/t/github-archive-checksums-may-change/25108 for another reason to prefer specialised fetchers.
