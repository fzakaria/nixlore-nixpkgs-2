From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pythonPackages.pyyaml: 5.3.1 -> 5.4.1
Date: Fri, 29 Jan 2021 09:20:12 +0000
Message-ID: <110525.rc566682873@nixpkgs.nixlore.dev>
In-Reply-To: <110525.rc566527781@nixpkgs.nixlore.dev>
References: <110525@nixpkgs.nixlore.dev> <110525.rc566527781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110525#discussion_r566682873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -84,11 +84,11 @@ in with py.pkgs; buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "aiohttp==3.7.1" "aiohttp>=3.6.3" \

Done
