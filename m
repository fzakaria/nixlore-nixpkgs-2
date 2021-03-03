From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urserver: 3.6.0.745 -> 3.9.0.2465
Date: Wed, 03 Mar 2021 20:03:22 +0000
Message-ID: <114727.rc586739809@nixpkgs.nixlore.dev>
In-Reply-To: <114727.rc584908259@nixpkgs.nixlore.dev>
References: <114727@nixpkgs.nixlore.dev> <114727.rc584908259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114727#discussion_r586739809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/urserver/default.nix b/pkgs/servers/urserver/default.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "urserver";
> -  version = "3.6.0.745";
> +  version = "3.9.0.2465";
>  
>    src = fetchurl {
> -    url = "https://www.unifiedremote.com/static/builds/server/linux-x64/745/urserver-${version}.tar.gz";
> -    sha256 = "1ib9317bg9n4knwnlbrn1wfkyrjalj8js3a6h7zlcl8h8xc0szc8";
> +    url = "https://www.unifiedremote.com/static/builds/server/linux-x64/${builtins.elemAt (builtins.splitVersion "${version}") 3}/urserver-${version}.tar.gz";

I thought they where globally enabled. Not sure if builtins or lib is prefered.
