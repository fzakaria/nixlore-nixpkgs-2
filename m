From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Fri, 23 Oct 2020 15:28:28 +0000
Message-ID: <99345.rc510965027@nixpkgs.nixlore.dev>
In-Reply-To: <99345.rc510619794@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev> <99345.rc510619794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#discussion_r510965027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -16,34 +15,28 @@
> [...]
> -  version = "1.16.2";
> +  version = "1.18.0";
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [
> +    "out"
> +    "dev"
> +    # "devdoc" # disabled until `hotdoc` is packaged in nixpkgs

I wonder if it even makes sense to try to build docs ourselves instead of using a separate package just extracting the tarball, as suggested in the release notes https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-714186302
