From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update python3Packages.{markupsafe,jinja2,itsdangerous,werkzeug,flask,click}
Date: Thu, 03 Jun 2021 01:32:29 +0000
Message-ID: <125414.rc644421775@nixpkgs.nixlore.dev>
In-Reply-To: <125414.rc644266145@nixpkgs.nixlore.dev>
References: <125414@nixpkgs.nixlore.dev> <125414.rc644266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125414#discussion_r644421775
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -1,20 +1,33 @@
> [...]
>    pname = "click";
> -  version = "7.1.2";
> +  version = "8.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "d2b5255c7c6349bc1bd1e59e08cd12acbbd63ce649f2588755783aa94dfb6b1a";
> +    sha256 = "0ymdyf37acq4qxh038q0xx44qgj6y2kf0jd0ivvix6qij88w214c";

I would probably make that case, but I don't feel strongly enough about it to hold up this particular PR.

Whether there's a policy or not, my de facto understanding was that ``fetchPypi`` sources use the PyPi Sha256, based on many auto-updates that it seems @FRidh does. I'm fine with it as-is for this PR
