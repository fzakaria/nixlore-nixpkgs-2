From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Fri, 03 Feb 2023 21:48:34 +0000
Message-ID: <214384.rc1096313354@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1096116750@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1096116750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096313354
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -1,46 +1,46 @@
> [...]
> -
> -  buildInputs = [
> -    libsoup
> +    ninja
>    ];
>  
>    propagatedBuildInputs = [
> -    glib

The dep doesn't seem necessary anymore; it builds without.
