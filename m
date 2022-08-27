From: "xerbalind" <xerbalind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-material-icons-gtk: init at unstable-2021-07-25
Date: Sat, 27 Aug 2022 20:09:54 +0000
Message-ID: <188402.rc956619008@nixpkgs.nixlore.dev>
In-Reply-To: <188402.rc956583542@nixpkgs.nixlore.dev>
References: <188402@nixpkgs.nixlore.dev> <188402.rc956583542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188402#discussion_r956619008
X-GitHub-Login: xerbalind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TheGreatMcPain";
> +    repo = pname;
> +    rev= "cc255d43322ad646bb35924accb0778d5e959626";
> +    sha256="sha256-1O34p9iZelqRFBloOSZkxV0Z/7Jffciptpj3fwXPHbc=";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];

This is better as gtk3 is only being used at build-time: gtk-update-icon-cache
