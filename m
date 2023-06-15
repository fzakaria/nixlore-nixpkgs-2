From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.15 -> 1.9.2
Date: Thu, 15 Jun 2023 07:34:57 +0000
Message-ID: <233324.rc1230570194@nixpkgs.nixlore.dev>
In-Reply-To: <233324.rc1230288650@nixpkgs.nixlore.dev>
References: <233324@nixpkgs.nixlore.dev> <233324.rc1230288650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233324#discussion_r1230570194
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -122,18 +123,18 @@ let
> [...]
>    # daemon, plug-ins and libfwupdplugin go to out
>    # CLI programs go to out
>    outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
>  
>    src = fetchFromGitHub {
> -    owner = "fwupd";
> -    repo = "fwupd";
> +    owner = finalAttrs.pname;

Right, I reverted this part, thanks.
