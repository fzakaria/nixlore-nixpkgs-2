From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Wed, 07 Apr 2021 08:02:37 +0000
Message-ID: <110398.rc608429425@nixpkgs.nixlore.dev>
In-Reply-To: <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r608429425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    cp app/build/libs/SceneBuilder-${version}-all.jar $out/share/${pname}/${pname}.jar
> +    cp app/build/resources/main/com/oracle/javafx/scenebuilder/app/SB_Logo.png $out/share/icons/hicolor/128x128/apps/scenebuilder.png
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    echo "''${gappsWrapperArgs[@]}"

```suggestion
```
