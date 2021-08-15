From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ballerburg: include desktop file and icon
Date: Sun, 15 Aug 2021 09:36:58 +0000
Message-ID: <133792.rc689061058@nixpkgs.nixlore.dev>
In-Reply-To: <133792.patch.b40971db7fc3@nixpkgs.nixlore.dev>
References: <133792@nixpkgs.nixlore.dev> <133792.patch.b40971db7fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133792#discussion_r689061058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ballerburg/default.nix b/pkgs/games/ballerburg/default.nix
> @@ -9,10 +9,40 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-BiX0shPBGA8sshee8rxs41x+mdsrJzBqhpDDic6sYwA=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  icon = fetchurl {

Please move this into a let in.
