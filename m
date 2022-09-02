From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 3.0.3785 -> 4.0.4736
Date: Fri, 02 Sep 2022 16:27:07 +0000
Message-ID: <181126.rc961843503@nixpkgs.nixlore.dev>
In-Reply-To: <181126.rc948319907@nixpkgs.nixlore.dev>
References: <181126@nixpkgs.nixlore.dev> <181126.rc948319907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181126#discussion_r961843503
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp -prd *.dll *.so gozip func $out/bin
> +    cp -prd * gozip func $out/bin

Just out of curiosity what was failing? Unfortunately I don't work with this tool much anymore so I haven't had much time to troubleshoot/validate updates to this package. Last I had worked on it there was an issue where it was referencing a hard coded path to `bash` that was causing some issues with I think push functions to azure but its been a while since I've used..
