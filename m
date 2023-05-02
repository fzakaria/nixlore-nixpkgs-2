From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-icon-theme: init at unstable-2021-07-21
Date: Tue, 02 May 2023 04:37:51 +0000
Message-ID: <229365.rc1182074340@nixpkgs.nixlore.dev>
In-Reply-To: <229365.patch.9647ad3dc835@nixpkgs.nixlore.dev>
References: <229365@nixpkgs.nixlore.dev> <229365.patch.9647ad3dc835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229365#discussion_r1182074340
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/dracula-icon-theme/default.nix b/pkgs/data/icons/dracula-icon-theme/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +let
> +  themeName = "Dracula";
> +  version = "2021-07-21";

```suggestion
  version = "unstable-2021-07-21";
```

see, https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
