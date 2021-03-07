From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.defusedxml: 0.6.0 -> 0.7.0
Date: Sun, 07 Mar 2021 15:14:47 +0000
Message-ID: <115251.rc589044403@nixpkgs.nixlore.dev>
In-Reply-To: <115251.rc588965991@nixpkgs.nixlore.dev>
References: <115251@nixpkgs.nixlore.dev> <115251.rc588965991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115251#discussion_r589044403
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/defusedxml/default.nix b/pkgs/development/python-modules/defusedxml/default.nix
> @@ -1,11 +1,25 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "f684034d135af4c6cbb949b8a4d2ed61634515257a67299e5f940fbaa34377f5";
> +    sha256 = "183fz8xwclhkirwpvpldyypn47r8lgzfz2mk9jgyg7b37jg5vcc6";
> +  };
> +
> +  pythonImportsCheck = [ "defusedxml" ];

Uh, I'm a bit baffled why you merge this anyway. The tests are working upstream.

https://github.com/tiran/defusedxml/runs/2029830851
