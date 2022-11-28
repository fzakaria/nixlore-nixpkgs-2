From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 1.4 -> 1.5
Date: Mon, 28 Nov 2022 21:45:54 +0000
Message-ID: <198775.rc1034084015@nixpkgs.nixlore.dev>
In-Reply-To: <198775.patch.d865afb0a5c9@nixpkgs.nixlore.dev>
References: <198775@nixpkgs.nixlore.dev> <198775.patch.d865afb0a5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198775#discussion_r1034084015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -28,20 +30,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      pygobject3
> +    dbus-python
>    ];
>  
>    # Prevent double wrapping because of wrapGAppsHook
>    dontWrapGApps = true;
>    # https://github.com/NixOS/nixpkgs/issues/56943
>    strictDeps = false;

This got fixed when gobject-introspection is in nativeBuildInputs
