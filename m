From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5: set default session to plasma X11 and fix sddm
Date: Sun, 31 Oct 2021 20:52:52 +0000
Message-ID: <143673.rc739874753@nixpkgs.nixlore.dev>
In-Reply-To: <143673.patch.91812b84b8b2@nixpkgs.nixlore.dev>
References: <143673@nixpkgs.nixlore.dev> <143673.patch.91812b84b8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143673#discussion_r739874753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -280,7 +280,8 @@ in
>              null;
>          example = "gnome";
>          description = ''
> -          Graphical session to pre-select in the session chooser (only effective for GDM and LightDM).
> +          Graphical session to pre-select in the session chooser (only effective for GDM, LightDM
> +          and SDDM).

```suggestion
          Graphical session to pre-select in the session chooser (only effective for GDM, LightDM and SDDM).
```
