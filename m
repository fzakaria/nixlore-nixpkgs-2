From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Wed, 07 Apr 2021 08:01:43 +0000
Message-ID: <110398.rc608428863@nixpkgs.nixlore.dev>
In-Reply-To: <110398.patch.ddfc9e0dc3dd@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.patch.ddfc9e0dc3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r608428863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ desktopItem ];
> +
> +  meta = with lib; {
> +    description = "JavaFx application to visualize and modify the scenegraph of running JavaFx applications.";
> +    longDescription = "A JavaFX application designed to make it simple to understand the current state of your application scenegraph, and to also easily manipulate properties of the scenegraph without having to keep editing your code. This lets you find bugs, and get things pixel perfect without having to do the compile-check-compile dance.";

```suggestion
    longDescription = ''
      A JavaFX application designed to make it simple to understand the current state of your application scenegraph,
      and to also easily manipulate properties of the scenegraph without having to keep editing your code.
      This lets you find bugs, and get things pixel perfect without having to do the compile-check-compile dance.
    '';
```
