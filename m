From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 0.pre+unstable=2021-08-30 -> unstable-2022-10-22
Date: Fri, 28 Oct 2022 09:49:44 +0000
Message-ID: <197698.rc1007878836@nixpkgs.nixlore.dev>
In-Reply-To: <197698.rc1006319581@nixpkgs.nixlore.dev>
References: <197698@nixpkgs.nixlore.dev> <197698.rc1006319581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197698#discussion_r1007878836
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
> @@ -21,14 +21,14 @@ stdenv.mkDerivation rec {
>  
>    dontConfigure = true;
>  
> -  # It is easier to emulate build.sh script
> +  patchPhase = ''

Thanks for the explanations.
