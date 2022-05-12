From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2690,992} -> {2725,1014}
Date: Thu, 12 May 2022 19:32:47 +0000
Message-ID: <172743.rc871742477@nixpkgs.nixlore.dev>
In-Reply-To: <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
References: <172743@nixpkgs.nixlore.dev> <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172743#discussion_r871742477
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -45,6 +45,10 @@
>  stdenv.mkDerivation rec {
>    inherit pname version src;
>  
> +  # Replace icons licensed under CC BY-ND 3.0
> +  # with free ones to allow for binary redistribution
> +  patches = [ ./yuzu-free-icons.patch ];

It would be nice if you could link to the pull request with the patch so that we can remove it once thats merged, could also explain why we need to use a locally generated copy.
