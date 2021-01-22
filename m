From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Fri, 22 Jan 2021 00:14:59 +0000
Message-ID: <110398.rc562281642@nixpkgs.nixlore.dev>
In-Reply-To: <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r562281642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    }
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Scene Builder";
> +    exec = "scenebuilder";
> +    icon = "scenebuilder";
> +    comment = "Scene Builder is a visual, drag'n'drop, layout tool for designing JavaFX application user     interfaces.";

```suggestion
    comment = "Scene Builder is a visual, drag'n'drop, layout tool for designing JavaFX application user interfaces.";
```
