From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash: fix android cross-compile
Date: Fri, 23 Sep 2022 19:50:30 +0000
Message-ID: <192630.rc979019544@nixpkgs.nixlore.dev>
In-Reply-To: <192630.rc979009769@nixpkgs.nixlore.dev>
References: <192630@nixpkgs.nixlore.dev> <192630.rc979009769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192630#discussion_r979019544
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
> @@ -33,7 +33,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1alv68wplnfdm6mh39hm57060xgssb9vqca4yr1cyva0c342n0fc";
>    };
>  
> -  hardeningDisable = [ "format" ];
> +  hardeningDisable = [ "format" ]
> +  # https://android.googlesource.com/platform/bionic/+/1342527b5791a53bf441322ab9adf41c8e060a1e%5E2..1342527b5791a53bf441322ab9adf41c8e060a1e/

Should be fixed in the newer commit
