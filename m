From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] figma: init at 0.8.1
Date: Sun, 05 Dec 2021 05:12:53 +0000
Message-ID: <136387.rc762511815@nixpkgs.nixlore.dev>
In-Reply-To: <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev> <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387#discussion_r762511815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,133 @@
> +{ pkgs, lib
> +# Specify any font packages to include
> +# e.g. figma.override { fonts = [ noto-fonts fira-code ]; }
> +, fonts ? [ ], ... }:
> +
> +with pkgs;

```suggestion
```
That shouldn't be done.
