From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] schemes: init at 0.2.0
Date: Sun, 23 Apr 2023 02:15:44 +0000
Message-ID: <227706.rc1174493709@nixpkgs.nixlore.dev>
In-Reply-To: <227706.patch.2a06edce7877@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev> <227706.patch.2a06edce7877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706#discussion_r1174493709
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    gtksourceview5
> +    libpanel
> +  ];
> +
> +  meta = with lib; {
> +    description = "Edit GtkSourceView style-schemes for an application or platform";
> +    homepage = "https://gitlab.gnome.org/chergert/schemes";
> +    mainProgram = "schemes";

Is this line necessary? mainProgram defaults to pname, afaicr.
