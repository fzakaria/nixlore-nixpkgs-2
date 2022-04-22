From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amberol: init at 0.3.0
Date: Fri, 22 Apr 2022 07:58:24 +0000
Message-ID: <169012.rc855876950@nixpkgs.nixlore.dev>
In-Reply-To: <169012.patch.b481025616b5@nixpkgs.nixlore.dev>
References: <169012@nixpkgs.nixlore.dev> <169012.patch.b481025616b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169012#discussion_r855876950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amberol/default.nix b/pkgs/applications/audio/amberol/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    meson
> +    ninja
> +    pkg-config
> +    reuse
> +    wrapGAppsHook

wrapGAppsHook4
