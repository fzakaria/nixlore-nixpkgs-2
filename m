From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripdrag: make gtk theming function properly by adding wrapGAppsHook
Date: Tue, 25 Jul 2023 13:27:32 +0000
Message-ID: <245284.rc1273546059@nixpkgs.nixlore.dev>
In-Reply-To: <245284.patch.0033cb9568a2@nixpkgs.nixlore.dev>
References: <245284@nixpkgs.nixlore.dev> <245284.patch.0033cb9568a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245284#discussion_r1273546059
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ripdrag/default.nix b/pkgs/tools/misc/ripdrag/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, rustPlatform, fetchCrate, pkg-config, gtk4 }:
> +{ lib, rustPlatform, fetchCrate, pkg-config, wrapGAppsHook, gtk4 }:

```suggestion
{ lib, rustPlatform, fetchCrate, pkg-config, wrapGAppsHook4, gtk4 }:
```
