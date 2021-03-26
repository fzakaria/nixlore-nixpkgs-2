From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: add disconnects hotfix
Date: Fri, 26 Mar 2021 12:35:15 +0000
Message-ID: <117680.rc602245973@nixpkgs.nixlore.dev>
In-Reply-To: <117680.rc602241285@nixpkgs.nixlore.dev>
References: <117680@nixpkgs.nixlore.dev> <117680.rc602241285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117680#discussion_r602245973
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -44,6 +44,11 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
>  
> +  patches = [
> +    # disconnect fix -> https://github.com/bluez/bluez/commit/28ddec8d6
> +    ./28ddec8d6.patch

I was actually looking into github docs on how to do it properly! Thanks.
