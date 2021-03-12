From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.werkzeug,python3Packages.aiohttp,python3Packages.async-upnp-client: fix build; pythonPackages.urllib3: disable failing test
Date: Fri, 12 Mar 2021 22:37:26 +0000
Message-ID: <115564.rc593489501@nixpkgs.nixlore.dev>
In-Reply-To: <115564.patch.38b8f9eb2427@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev> <115564.patch.38b8f9eb2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564#discussion_r593489501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -124,6 +124,8 @@ in {
>      venvShellHook
>      wheelUnpackHook;
>  
> +  pytest_6_1CheckHook = pytestCheckHook.override { pytest = pytest_6_1; };

Not sure if I need a self here but ofborg will probably tell me.
