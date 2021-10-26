From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web, schildichat-desktop: init at 1.9.0-sc.1
Date: Tue, 26 Oct 2021 13:31:32 +0000
Message-ID: <142662.rc736543485@nixpkgs.nixlore.dev>
In-Reply-To: <142662.patch.a4b1a955fe76@nixpkgs.nixlore.dev>
References: <142662@nixpkgs.nixlore.dev> <142662.patch.a4b1a955fe76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142662#discussion_r736543485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
> @@ -0,0 +1,131 @@
> [...]
> +, AppKit
> +, CoreServices
> +
> +, useWayland ? false
> +}:
> +
> +let
> +  pinData = (builtins.fromJSON (builtins.readFile ./pin.json));

```suggestion
  pinData = lib.importJSON ./pin.json;
```
