From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 23:45:11 +0000
Message-ID: <113230.rc576472373@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc576466220@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc576466220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576472373
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
> @@ -11,8 +11,19 @@ let
>  
>    inherit (lib) optionals optionalString;
>  
> +  version = "1.15.8";

Makes sense, updated to use `lib.versions.majorMinor`.
