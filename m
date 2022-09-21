From: "gpl" <gpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20210518.0 -> 20220905.0
Date: Wed, 21 Sep 2022 06:02:15 +0000
Message-ID: <189698.rc976066103@nixpkgs.nixlore.dev>
In-Reply-To: <189698.rc964640334@nixpkgs.nixlore.dev>
References: <189698@nixpkgs.nixlore.dev> <189698.rc964640334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189698#discussion_r976066103
X-GitHub-Login: gpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -1,127 +1,43 @@
> [...]
> 
>    src = fetchFromGitHub {
>      owner = "google";
> -    repo  = "gvisor";
> -    rev   = "release-${version}";
> -    sha256 = "15a6mlclnyfc9mx3bjksnnf4vla0xh0rv9kxdp34la4gw3c4hksn";
> +    repo = "gvisor";
> +    rev = "442a3cd44a0858ac2a8e773b6fbba67cf3bd3767";

https://github.com/NixOS/nixpkgs/pull/192188
