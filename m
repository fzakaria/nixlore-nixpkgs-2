From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.23 -> 0.3.24
Date: Fri, 19 Mar 2021 01:28:08 +0000
Message-ID: <116811.rc597347613@nixpkgs.nixlore.dev>
In-Reply-To: <116811.patch.fbdb248e54c1@nixpkgs.nixlore.dev>
References: <116811@nixpkgs.nixlore.dev> <116811.patch.fbdb248e54c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116811#discussion_r597347613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/README.md b/nixos/modules/services/desktops/pipewire/README.md
> @@ -0,0 +1,6 @@
> +# Updating
> +
> +1. Update the version & hash in pkgs/development/libraries/pipewire/default.nix
> +2. run `nix build -I nixpkgs=/path/to/nixpkgs/checkout` nixpkgs.pipewire nixpkgs.pipewire.mediaSession

```suggestion
2. run `nix build -f /path/to/nixpkgs/checkout pipewire pipewire.mediaSession`
```
