From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 12 Dec 2021 03:36:48 +0000
Message-ID: <95831.rc767218485@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc767218054@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc767218054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r767218485
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -30,6 +31,9 @@
>  , nodejs
>  , mkYarnModules
>  , qmake
> +, server ? false # build server version
> +, sqlite

sorry, not null, I mean not defined (and by argument list I meant attr set I think)
