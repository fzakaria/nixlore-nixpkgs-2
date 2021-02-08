From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: fix missing pixbuf module
Date: Mon, 08 Feb 2021 22:08:57 +0000
Message-ID: <112325.rc572411636@nixpkgs.nixlore.dev>
In-Reply-To: <112325.patch.bcc27ecc8b1d@nixpkgs.nixlore.dev>
References: <112325@nixpkgs.nixlore.dev> <112325.patch.bcc27ecc8b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112325#discussion_r572411636
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnomecast/default.nix b/pkgs/applications/video/gnomecast/default.nix
> @@ -16,6 +16,10 @@ buildPythonApplication rec {
>      gtk3 gobject-introspection
>    ];
>  
> +  # NOTE: gobject-introspection does not run with strictDeps

In this case this is actually about gdk-pixbuf setup hook having the same issue. Could you adjust the comment to reflect that?
