From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Fri, 21 Oct 2022 23:04:26 +0000
Message-ID: <196849.rc1002242110@nixpkgs.nixlore.dev>
In-Reply-To: <196849.patch.6b93450a5c28@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.patch.6b93450a5c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1002242110
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter-gtk/default.nix b/pkgs/development/libraries/clutter-gtk/default.nix
> @@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
>      sha256 = "01ibniy4ich0fgpam53q252idm7f4fn5xg5qvizcfww90gn9652j";
>    };
>  
> +  postPatch = ''

For GNOME packages, we are standardizing the attribute ordering to https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md.
