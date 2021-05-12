From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 15:40:12 +0000
Message-ID: <122642.rc631158814@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc631043539@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc631043539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631158814
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      gnome3.vala
> +      gnome2.gtk-doc
> +      wrapGAppsHook
> +    ];
> +  });
> +
> +  chimara = (stdenv.mkDerivation {
> +    name = "chimara";

Changed both of these to pname + version.
