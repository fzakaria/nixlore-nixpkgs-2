From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soil: fix dead url, enable on darwin
Date: Fri, 30 Oct 2020 11:29:05 +0000
Message-ID: <101042.rc515032004@nixpkgs.nixlore.dev>
In-Reply-To: <101042.patch.981c8bb5e24f@nixpkgs.nixlore.dev>
References: <101042@nixpkgs.nixlore.dev> <101042.patch.981c8bb5e24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101042#discussion_r515032004
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soil/default.nix b/pkgs/development/libraries/soil/default.nix
> @@ -1,28 +1,41 @@
> [...]
>    name = "soil";
>  
> -  src = fetchurl {
> -    url    = "http://www.lonesock.net/files/soil.zip";
> -    sha256 = "00gpwp9dldzhsdhksjvmbhsd2ialraqbv6v6dpikdmpncj6mnc52";
> +  src = fetchzip {
> +    url = "https://web.archive.org/web/20200104042737id_/http://www.lonesock.net/files/soil.zip";
> +    sha256 = "1c05nwbnfdgwaz8ywn7kg2xrcvrcbpdyhcfkkiiwk69zvil0pbgd";

Tried downloading myself and got the old `00gpwp9dldzhsdhksjvmbhsd2ialraqbv6v6dpikdmpncj6mnc52` hash, just like I would expect.
