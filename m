From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playfair-display: initial at version 1.202
Date: Sun, 10 Oct 2021 16:27:42 +0000
Message-ID: <141181.rc725664010@nixpkgs.nixlore.dev>
In-Reply-To: <141181.patch.d5803d6aecb7@nixpkgs.nixlore.dev>
References: <141181@nixpkgs.nixlore.dev> <141181.patch.d5803d6aecb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141181#discussion_r725664010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/playfair-display/default.nix b/pkgs/data/fonts/playfair-display/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub }:
> +
> +fetchFromGitHub rec {
> +  rev = "7ae68c5da1c379fec062735cd702473fe3fb11f6";
> +  name = "playfair-display-${builtins.substring 0 6 rev}";

```suggestion
  pname = "playfair-display";
  version = "...";
```
Please use the unstable-XXXX-XX-XX format.
