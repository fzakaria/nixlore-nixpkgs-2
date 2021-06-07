From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Mon, 07 Jun 2021 09:35:42 +0000
Message-ID: <125156.rc646426302@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r646426302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/plasma-camera/default.nix b/pkgs/applications/graphics/plasma-camera/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, qtmultimedia
> +, qtquickcontrols2
> +}:
> +
> +mkDerivation rec {
> +  pname = "plasma-camera";
> +  # The last tagged version is more than a year old and slightly broken
> +  version = "2021-03-02";

```suggestion
  version = "unstable-2021-03-02";
```
