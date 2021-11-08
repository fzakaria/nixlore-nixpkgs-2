From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alfis: Add support for GUI dialogs
Date: Mon, 08 Nov 2021 10:38:42 +0000
Message-ID: <144635.rc744598410@nixpkgs.nixlore.dev>
In-Reply-To: <144635.rc743231647@nixpkgs.nixlore.dev>
References: <144635@nixpkgs.nixlore.dev> <144635.rc743231647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144635#discussion_r744598410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -1,6 +1,5 @@
> -{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config
> -, withGui ? true, webkitgtk, Cocoa, WebKit
> -}:
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config, withGui ? true

> withGui is used to determine whether the user wants to turn GUI on for the alfis application. It is not connected specifically to linux.

Yeah, you are right.
