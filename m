From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop-appimage: refactor - added desktop entry
Date: Sun, 27 Mar 2022 14:10:57 +0000
Message-ID: <165848.rc835913498@nixpkgs.nixlore.dev>
In-Reply-To: <165848.patch.fc5e712dcc2a@nixpkgs.nixlore.dev>
References: <165848@nixpkgs.nixlore.dev> <165848.patch.fc5e712dcc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165848#discussion_r835913498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix
> @@ -1,16 +1,42 @@
> [...]
> +    src = fetchurl {
> +      url = "https://github.com/oxen-io/session-desktop/releases/download/v${version}/session-desktop-linux-x86_64-${version}.AppImage";
> +      sha256 = "ca7754e59146633b71e66b02a90cff87e4f2574e57ff831ca4a5f983b7e2fbef";
> +    };
>    };
>  
> +  dontConfigure = true;
> +  dontBuild = true;

Does this break anything?
