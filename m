From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gns3-server: modified py-cpuinfo condition to >=
Date: Sun, 06 Jun 2021 21:31:16 +0000
Message-ID: <126008.rc646190526@nixpkgs.nixlore.dev>
In-Reply-To: <126008.patch.36e66916b8c6@nixpkgs.nixlore.dev>
References: <126008@nixpkgs.nixlore.dev> <126008.patch.36e66916b8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126008#discussion_r646190526
X-GitHub-Login: fabaff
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
> +      --replace "py-cpuinfo==7.0.0" "py-cpuinfo>=7.0.0"

https://github.com/GNS3/gns3-server/pull/1910 was merged.

Please add a comment that it should be removed with the next release.
