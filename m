From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: move excludePackages option for consistency
Date: Wed, 15 Mar 2023 21:21:28 +0000
Message-ID: <221376.rc1137786673@nixpkgs.nixlore.dev>
In-Reply-To: <221376.patch.62b3fd5fd2f2@nixpkgs.nixlore.dev>
References: <221376@nixpkgs.nixlore.dev> <221376.patch.62b3fd5fd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221376#discussion_r1137786673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -81,13 +81,89 @@ let
> [...]
> +        description = lib.mdDoc "Enable HiDPI scaling in Qt.";
> +      };
> +
> +      runUsingSystemd = mkOption {
> +        description = lib.mdDoc "Use systemd to manage the Plasma session";
> +        type = types.bool;
> +        default = true;
> +      };

This is now duplicated
