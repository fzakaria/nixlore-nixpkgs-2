From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages*.xmm7360-pci: unbreak for kernels > 5.14
Date: Thu, 02 Dec 2021 12:10:06 +0000
Message-ID: <148267.rc761032756@nixpkgs.nixlore.dev>
In-Reply-To: <148267.patch.14efc0258a21@nixpkgs.nixlore.dev>
References: <148267@nixpkgs.nixlore.dev> <148267.patch.14efc0258a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148267#discussion_r761032756
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xmm7360-pci/default.nix b/pkgs/os-specific/linux/xmm7360-pci/default.nix
> @@ -11,6 +11,20 @@ stdenv.mkDerivation rec {
>      sha256 = "1wdb0phqg9rj9g9ycqdya0m7lx24kzjlh25yw0ifp898ddxrrr0c";
>    };
>  
> +  patches = [

Note I did ship the patches here in-tree, as upstream seems to be somewhat unresponsive on merging these in.
