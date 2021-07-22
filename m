From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: 0.0.16 -> 0.0.17
Date: Thu, 22 Jul 2021 10:36:34 +0000
Message-ID: <123257.rc674682532@nixpkgs.nixlore.dev>
In-Reply-To: <123257.rc663416094@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev> <123257.rc663416094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257#discussion_r674682532
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -1,66 +1,127 @@
> [...]
>    SETUPTOOLS_SCM_PRETEND_VERSION = version;
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ glib libxcb cairo pango python37Packages.xcffib ];
> -
> -  pythonPath = with python37Packages; [
> -    xcffib
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];

Is lm_sensors a checkPhase dependency or a build time tool dependency ?
