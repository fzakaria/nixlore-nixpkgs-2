From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 11:46:23 +0000
Message-ID: <189091.rc967812931@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc959410891@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc959410891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967812931
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    libgda
> +    pango
> +  ];
> +
> +  nodeModules = mkYarnModules {
> +    inherit pname version;
> +    name = "${pname}-modules-${version}";
> +    packageJSON = ./package.json;

I meant something like this: https://github.com/NixOS/nixpkgs/blob/0b00606cf7509ab568e541ac00ce6a4e605ee95b/pkgs/tools/misc/sharedown/default.nix#L88-L90
