From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt515: update qtscript version
Date: Sun, 09 Oct 2022 04:34:04 +0000
Message-ID: <195166.rc990731608@nixpkgs.nixlore.dev>
In-Reply-To: <195166.patch.6cb7c514fc7c@nixpkgs.nixlore.dev>
References: <195166@nixpkgs.nixlore.dev> <195166.patch.6cb7c514fc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195166#discussion_r990731608
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
> @@ -3,7 +3,7 @@
>  let
>    version = "5.15.6";
>    overrides = {
> -    qtscript.version = "5.15.4";
> +    qtscript.version = "5.15.6";

This is equivalent to removing the override since it matches.
