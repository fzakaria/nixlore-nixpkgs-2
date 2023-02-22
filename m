From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 22 Feb 2023 10:01:47 +0000
Message-ID: <95412.rc1114098017@nixpkgs.nixlore.dev>
In-Reply-To: <95412.patch.ae3bad3972a6@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.patch.ae3bad3972a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r1114098017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appmenu-gtk3-module/default.nix b/pkgs/development/libraries/appmenu-gtk3-module/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  sourceRoot = "source/subprojects/appmenu-gtk-module";
> +
> +  nativeBuildInputs = [
> +    meson
> +    cmake
> +    pkg-config
> +    systemd

systemd is normally not used in nativeBuildInputs. You are sure about this?
