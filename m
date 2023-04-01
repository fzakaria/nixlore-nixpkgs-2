From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 12:20:11 +0000
Message-ID: <223939.rc1155103980@nixpkgs.nixlore.dev>
In-Reply-To: <223939.rc1155101971@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev> <223939.rc1155101971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#discussion_r1155103980
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -32,6 +32,8 @@
>  , lib32 ? null
>    # Whether to extract the GSP firmware
>  , firmware ? openSha256 != null
> +  # Override whether this includes IBT-compatible binary blobs
> +, hasIbtSupport ? null

I was trying to have it indicate that `null` = default behavior, but now realizing that doesn't really work. Will update in a minute
