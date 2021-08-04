From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Wed, 04 Aug 2021 13:23:34 +0000
Message-ID: <132395.rc682611409@nixpkgs.nixlore.dev>
In-Reply-To: <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev> <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#discussion_r682611409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -1,36 +1,57 @@
> [...]
> +    type = "Application";
> +    name = pname;
> +    desktopName = "Hyper";
> +    genericName = "Hyper Terminal";
> +    exec = "hyper";
> +    icon = "hyper";
> +    categories = "System;TerminalEmulator;";
>    };

```suggestion
  desktopItems = [
    (makeDesktopItem {
      type = "Application";
      name = pname;
      desktopName = "Hyper";
      genericName = "Hyper Terminal";
      exec = "hyper";
      icon = "hyper";
      categories = "System;TerminalEmulator;";
    })
  ];
```
