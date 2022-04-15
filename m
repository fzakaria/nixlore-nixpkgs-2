From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 2.1.49 -> 2.1.51
Date: Fri, 15 Apr 2022 21:15:49 +0000
Message-ID: <168300.rc851518447@nixpkgs.nixlore.dev>
In-Reply-To: <168300.patch.c9f742f7bc09@nixpkgs.nixlore.dev>
References: <168300@nixpkgs.nixlore.dev> <168300.patch.c9f742f7bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168300#discussion_r851518447
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -47,6 +54,9 @@ in
>  if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
>    name = "anki";
>  
> +  # Dependencies of anki that aren't part of the appimage

Nit: Anki's Linux package isn't an AppImage.
