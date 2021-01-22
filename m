From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Fri, 22 Jan 2021 00:16:07 +0000
Message-ID: <110398.rc562282083@nixpkgs.nixlore.dev>
In-Reply-To: <110398.r573839430@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.r573839430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r562282083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenicview/default.nix b/pkgs/development/tools/scenicview/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  '';
> +
> +  desktopItems = [ desktopItem ];
> +
> +  meta = with lib; {
> +    description = "Scenic View is a JavaFX application designed to make it simple to understand the current state of your application scenegraph, and to also easily manipulate properties of the scenegraph without having to keep editing your code. This lets you find bugs, and get things pixel perfect without having to do the compile-check-compile dance.";
> +    homepage = "https://github.com/JonathanGiles/scenic-view/";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
