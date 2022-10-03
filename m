From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: init at 3.5.3.223
Date: Mon, 03 Oct 2022 12:27:21 +0000
Message-ID: <194081.rc985724323@nixpkgs.nixlore.dev>
In-Reply-To: <194081.patch.f99c27e65376@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev> <194081.patch.f99c27e65376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081#discussion_r985724323
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/hmcl/default.nix b/pkgs/tools/games/minecraft/hmcl/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/huanghongxun/HMCL/releases/download/v${version}/HMCL-${version}.jar";
> +    sha256 = "sha256-8g2FMvAiAKfxJUY0G7wl6d44wOpVsknFHGZ85IkOzFc=";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://aur.archlinux.org/cgit/aur.git/plain/craft_table.png?h=hmcl-bin";

Could this be fixed to a specific commit instead? If they update the image on the AUR our hash gets invalidated now.
