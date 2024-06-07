From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pithos: 1.5.1 -> 1.6.0
Date: Fri, 07 Jun 2024 16:24:49 +0000
Message-ID: <193270.rc1631443774@nixpkgs.nixlore.dev>
In-Reply-To: <193270.rc1629451761@nixpkgs.nixlore.dev>
References: <193270@nixpkgs.nixlore.dev> <193270.rc1629451761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193270#discussion_r1631443774
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pithos/default.nix b/pkgs/applications/audio/pithos/default.nix
> @@ -22,6 +22,10 @@ pythonPackages.buildPythonApplication rec {
>  
>    nativeBuildInputs = [ meson ninja pkg-config appstream-glib wrapGAppsHook ];
>  
> +  propagatedNativeBuildInputs = [
> +    gobject-introspection
> +  ];

https://github.com/NixOS/nixpkgs/pull/318048
