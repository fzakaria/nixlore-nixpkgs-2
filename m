From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:32:40 +0000
Message-ID: <141883.rc797609816@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.fcf4c7f4d0e2@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.fcf4c7f4d0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797609816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma-for-qt6/default.nix b/pkgs/tools/misc/qarma-for-qt6/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, qt5compat
> +, pkg-config
> +, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
> +}:
> +
> +mkDerivation rec {
> +  pname = "qarma";
> +  version = "2021-10-05";

```suggestion
  version = "unstable-2021-10-05";
```
