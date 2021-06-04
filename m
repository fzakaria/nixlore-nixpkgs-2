From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gns3-server: fix build error
Date: Fri, 04 Jun 2021 15:35:11 +0000
Message-ID: <125580.rc645667160@nixpkgs.nixlore.dev>
In-Reply-To: <125580.rc645390476@nixpkgs.nixlore.dev>
References: <125580@nixpkgs.nixlore.dev> <125580.rc645390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125580#discussion_r645667160
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
> @@ -24,7 +24,8 @@ in python.pkgs.buildPythonPackage {
>  
>    postPatch = ''
>      substituteInPlace requirements.txt \
> -      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2"
> +      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2" \
> +      --replace "py-cpuinfo==7.0.0" "py-cpuinfo==8.0.0"

fixed
