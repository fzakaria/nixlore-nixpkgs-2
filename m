From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Wed, 14 Oct 2020 23:19:42 +0000
Message-ID: <95746.rc505059457@nixpkgs.nixlore.dev>
In-Reply-To: <95746.rc472092680@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.rc472092680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r505059457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -1,40 +1,83 @@
> [...]
> +    owner = "canonical";
> +    repo = "cloud-init";
> +    rev = version;
> +    sha256 = "sha256-QeY/fdIIUSsp5oNxyRtZwpTB747Jf5KAJuYY9yiKUvc=";
>    };
>  
> -  patches = [ ./add-nixos-support.patch ];
> +  patches = [ ./0001-add-nixos-support.patch ];

I think we should - the patch is generic enough for it.
