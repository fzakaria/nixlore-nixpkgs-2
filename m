From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Mon, 28 Sep 2020 14:18:03 +0000
Message-ID: <99004.rc495974588@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r495974588
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchzip }:
>  
>  let
> -  version = "3.4.6";
> +  version = "3.6.2";

Do `iosevka` and `iosevka-bin` always have to be in sync with each other? If so, I think we should ensure they'd always stay the same by changing this line to `version = iosevka.version;`.
