From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: 120.4.1 -> 121.0.0
Date: Tue, 20 Jul 2021 12:09:40 +0000
Message-ID: <130587.rc673063570@nixpkgs.nixlore.dev>
In-Reply-To: <130587.rc672925917@nixpkgs.nixlore.dev>
References: <130587@nixpkgs.nixlore.dev> <130587.rc672925917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130587#discussion_r673063570
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/simutrans/default.nix b/pkgs/games/simutrans/default.nix
> @@ -11,28 +11,28 @@ let
> [...]
> -  ver3 = "1";
> -  version =   "${ver1}.${ver2}.${ver3}";
> -  ver_dash =  "${ver1}-${ver2}-${ver3}";
> +  ver1 = "121";
> +  ver2 = "0";
> +  ver3 = "";
> +  version  = "${ver1}.${ver2}" + (if ver3 == "" then "" else ".${ver3}");
> +  ver_dash = "${ver1}-${ver2}" + (if ver3 == "" then "" else "-${ver3}");

ha, went looking for that and failed. Ty.
