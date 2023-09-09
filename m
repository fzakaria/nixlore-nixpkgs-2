From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camunda-modeler: init at 5.13.0
Date: Sat, 09 Sep 2023 17:33:29 +0000
Message-ID: <246576.rc1320614911@nixpkgs.nixlore.dev>
In-Reply-To: <246576.patch.43655d6ee26d@nixpkgs.nixlore.dev>
References: <246576@nixpkgs.nixlore.dev> <246576.patch.43655d6ee26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246576#discussion_r1320614911
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/camunda-modeler/default.nix b/pkgs/applications/misc/camunda-modeler/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, fetchurl
> +, electron
> +, makeWrapper
> +, makeDesktopItem
> +, copyDesktopItems
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
