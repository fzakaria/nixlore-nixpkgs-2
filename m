From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roon-{bridge,server}: use stable src urls
Date: Tue, 28 Sep 2021 16:42:47 +0000
Message-ID: <139664.rc717763052@nixpkgs.nixlore.dev>
In-Reply-To: <139664.rc717242511@nixpkgs.nixlore.dev>
References: <139664@nixpkgs.nixlore.dev> <139664.rc717242511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139664#discussion_r717763052
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -9,16 +9,18 @@
> [...]
> +  major = "1";
> +  minor = "8";
> +  build = "831";
> +in
> +stdenv.mkDerivation {
>    pname = "roon-server";
> -  version = "1.8-831";
> +  version = "${major}.${minor}-${build}";

Nice catch, fixed :)
