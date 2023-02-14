From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Tue, 14 Feb 2023 16:41:17 +0000
Message-ID: <215715.rc1106079504@nixpkgs.nixlore.dev>
In-Reply-To: <215715.rc1103443774@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev> <215715.rc1103443774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#discussion_r1106079504
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -37,18 +37,16 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    ];
>  
>    propagatedBuildInputs = [
>      appstream-glib
>      python3.pkgs.pygobject3
> -    gobject-introspection
>      gettext
> +    gtk3

fix'd
