From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: 2.0.2->2.0.3
Date: Mon, 12 Sep 2022 20:06:29 +0000
Message-ID: <190875.rc968885753@nixpkgs.nixlore.dev>
In-Reply-To: <190875.patch.22b097e86b13@nixpkgs.nixlore.dev>
References: <190875@nixpkgs.nixlore.dev> <190875.patch.22b097e86b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190875#discussion_r968885753
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -24,13 +24,13 @@ let
> [...]
> +  version = "2.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "Syllo";
>      repo = "nvtop";
> -    rev = version;
> -    sha256 = "sha256-TlhCU7PydzHG/YMlk922mxEJ3CZw40784U0w1YawI3I=";
> +    rev = "59975536974039fab398d0811d168758f523286a";

can you please pick the version and add the commit via fetchpatch as patche.
