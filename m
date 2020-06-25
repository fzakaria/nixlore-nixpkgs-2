From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corerad: 0.2.6 -> 0.2.7
Date: Thu, 25 Jun 2020 02:54:12 +0000
Message-ID: <91458.rc445279328@nixpkgs.nixlore.dev>
In-Reply-To: <91458.rc445278401@nixpkgs.nixlore.dev>
References: <91458@nixpkgs.nixlore.dev> <91458.rc445278401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91458#discussion_r445279328
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -1,24 +1,28 @@
> [...]
>  
> -  vendorSha256 = "1431fvi9b0id3zhgkxhiampc5avvp998lncyd5l2gn5py3qz6sdl";
> +  vendorSha256 = "19hp8xqr50v8h9vblihalvkb9ll8c0v4p071j9j1zkbjhnb07rca";
>  
>    buildFlagsArray = ''
>      -ldflags=
> -    -X github.com/mdlayher/corerad/internal/build.linkTimestamp=1591474872
> +    -X github.com/mdlayher/corerad/internal/build.linkTimestamp=1593050100

Yep, this is something I've been meaning to automate but I haven't actually figured out how yet.

However, I did just find https://nixos.org/nixpkgs/manual/#chap-stdenv:

> set-source-date-epoch-to-latest.sh
> This sets SOURCE_DATE_EPOCH to the modification time of the most recent file.

So perhaps I can figure out how to plumb this in. Should I do it in this PR?
