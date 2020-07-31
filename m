From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qds_sdk: 1.12.0 -> 1.15.2
Date: Fri, 31 Jul 2020 00:24:45 +0000
Message-ID: <94263.rc463341742@nixpkgs.nixlore.dev>
In-Reply-To: <94263.patch.607e8165f057@nixpkgs.nixlore.dev>
References: <94263@nixpkgs.nixlore.dev> <94263.patch.607e8165f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94263#discussion_r463341742
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -7,33 +7,41 @@
> [...]
>      rev = "V${version}";
> -    sha256 = "18xhvlcfki8llv7fw2r5yfk20zds3gr78b4klwm9mkvhlhwds9rx";
> +    sha256 = "0xxg9s0y6fz7vb1kab4q93q7ryi71z8x6q9qspm6s506yr3mc67l";
>    };
>  
> -  propagatedBuildInputs = [ 
> +  patch = [
> +    (fetchpatch {

Please add a comment as to why this patch is needed for this version.
