From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pythonPackages.pyyaml: 5.3.1 -> 5.4.1
Date: Fri, 29 Jan 2021 01:53:18 +0000
Message-ID: <110525.rc566527781@nixpkgs.nixlore.dev>
In-Reply-To: <110525.patch.c65a1caf2f2c@nixpkgs.nixlore.dev>
References: <110525@nixpkgs.nixlore.dev> <110525.patch.c65a1caf2f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110525#discussion_r566527781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -84,11 +84,11 @@ in with py.pkgs; buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "aiohttp==3.7.1" "aiohttp>=3.6.3" \

That is not unpinning PyYAML. Please update the commit message.
