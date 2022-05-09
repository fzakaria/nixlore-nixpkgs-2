From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thiefmd: 0.2.4 -> 0.2.5-stability
Date: Mon, 09 May 2022 14:20:30 +0000
Message-ID: <172024.rc868069495@nixpkgs.nixlore.dev>
In-Reply-To: <172024.rc868066194@nixpkgs.nixlore.dev>
References: <172024@nixpkgs.nixlore.dev> <172024.rc868066194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172024#discussion_r868069495
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thiefmd/default.nix b/pkgs/applications/editors/thiefmd/default.nix
> @@ -4,13 +4,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "thiefmd";
> -  version = "0.2.4";
> +  version = "0.2.5";
> +  version_code = "stability";

Yes, we can. Not sure if that would affect Repology, but joining both codes work.
