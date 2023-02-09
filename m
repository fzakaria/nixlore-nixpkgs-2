From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Thu, 09 Feb 2023 16:18:25 +0000
Message-ID: <214384.rc1101717188@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1101657738@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1101657738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1101717188
X-GitHub-Login: wegank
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

Fair. One of my concerns was that `fetchzip` would pull `unzip` as an unnecessary dependency, but your arguments look good to me.
