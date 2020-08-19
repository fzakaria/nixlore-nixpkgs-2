From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 19 Aug 2020 15:00:33 +0000
Message-ID: <95412.rc473097029@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471446478@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471446478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r473097029
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/appmenu-gtk-module/trunk/80-appmenu-gtk-module";
> +      sha256 = "1g4zjqnr89achb8k97j26f0dl8wy7afm4dbdmmq60mdqlx76q02c";
> +};
> +in
> +stdenv.mkDerivation {
> +  pname = "appmenu-gtk-module";
> +  version = "0.7.3.2";
> +  src = fetchFromGitLab {

Done both now. Seems to work as desired.
