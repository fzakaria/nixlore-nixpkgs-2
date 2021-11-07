From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 14:30:47 +0000
Message-ID: <144949.rc744267325@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.801d9162a29f@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.801d9162a29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744267325
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +}:
>  
>  let
>    mono-addins = dotnetPackages.MonoAddins;
>  in
>  buildDotnetPackage rec {
> -  name = "pinta-1.6";
> -

Maybe a dumb question because I don't know how `buildDotnetPackage` works, but where is the `pname` :thinking: ?
