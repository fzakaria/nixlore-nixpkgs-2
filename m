From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yambar-hyprland-wses: init at 0.1.0
Date: Fri, 01 Sep 2023 02:52:48 +0000
Message-ID: <252319.rc1312477611@nixpkgs.nixlore.dev>
In-Reply-To: <252319.patch.97c5f6389997@nixpkgs.nixlore.dev>
References: <252319@nixpkgs.nixlore.dev> <252319.patch.97c5f6389997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252319#discussion_r1312477611
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yambar-hyprland-wses/default.nix b/pkgs/applications/misc/yambar-hyprland-wses/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-furHj1AAFgNiNHP9RBsVrIvrDckSKU8FXilzH9TQ99c=";
> +  };
> +
> +  cargoHash = "sha256-/ewEgrBxRw5Xii5PX1GLKzBrZjgnzYc/Hz+M1pJpncQ=";
> +
> +  meta = {
> +    description = "Enable Yambar to show Hyprland workspaces.";

```suggestion
    description = "Enable Yambar to show Hyprland workspaces";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
