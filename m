From: "gpl" <gpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20210518.0 -> 20220905.0
Date: Wed, 07 Sep 2022 09:33:22 +0000
Message-ID: <189698.rc964614407@nixpkgs.nixlore.dev>
In-Reply-To: <189698.rc962311257@nixpkgs.nixlore.dev>
References: <189698@nixpkgs.nixlore.dev> <189698.rc962311257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189698#discussion_r964614407
X-GitHub-Login: gpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -1,127 +1,35 @@
> [...]
> 
>    src = fetchFromGitHub {
>      owner = "google";
> -    repo  = "gvisor";
> -    rev   = "release-${version}";
> -    sha256 = "15a6mlclnyfc9mx3bjksnnf4vla0xh0rv9kxdp34la4gw3c4hksn";
> +    repo = "gvisor";
> +    rev = "6ca97ef2ce1c668df98b8d25293ad58f699116a4";

Doesn't work here because upstream doesn't provide releases for the synthetic go branch.
