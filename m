From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop-appimage: 1.7.3 -> 1.7.4
Date: Thu, 28 Oct 2021 12:10:37 +0000
Message-ID: <143329.rc738325178@nixpkgs.nixlore.dev>
In-Reply-To: <143329.rc738224000@nixpkgs.nixlore.dev>
References: <143329@nixpkgs.nixlore.dev> <143329.rc738224000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143329#discussion_r738325178
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix
> @@ -4,13 +4,13 @@
>  }:
>  
>  let
> -  version = "1.7.3";
> +  version = "1.7.4";
>  in
>  appimageTools.wrapType2 {
>    name = "session-desktop-appimage-${version}";

@SuperSandro2000 opened a new pr implementing pname+version for appimageTools.*: https://github.com/NixOS/nixpkgs/pull/143347
We can change it in a new pr
