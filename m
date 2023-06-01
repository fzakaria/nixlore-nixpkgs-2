From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-systray: init at 2022-10-19
Date: Thu, 01 Jun 2023 12:35:15 +0000
Message-ID: <219502.rc1213084084@nixpkgs.nixlore.dev>
In-Reply-To: <219502.patch.527b33658833@nixpkgs.nixlore.dev>
References: <219502@nixpkgs.nixlore.dev> <219502.patch.527b33658833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219502#discussion_r1213084084
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tailscale-systray/default.nix b/pkgs/applications/misc/tailscale-systray/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, pkg-config
> +, gtk3
> +, libayatana-appindicator
> +, ... }:
> +with lib;

```suggestion
```

Please only put this on `meta`
