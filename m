From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mousai: init at 0.3.1
Date: Sun, 04 Apr 2021 21:15:18 +0000
Message-ID: <118498.rc606854630@nixpkgs.nixlore.dev>
In-Reply-To: <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev> <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498#discussion_r606854630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -0,0 +1,66 @@
> +{ fetchurl
> +, stdenv
> +, meson
> +, ninja
> +, pkgconfig

```suggestion
, pkg-config
```
