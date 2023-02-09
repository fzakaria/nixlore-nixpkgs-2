From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipboard-jh: init at 0.3.2
Date: Thu, 09 Feb 2023 21:26:08 +0000
Message-ID: <207928.rc1102040211@nixpkgs.nixlore.dev>
In-Reply-To: <207928.r1292041806@nixpkgs.nixlore.dev>
References: <207928@nixpkgs.nixlore.dev> <207928.r1292041806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207928#discussion_r1102040211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipboard/default.nix b/pkgs/tools/misc/clipboard/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    xorg.libX11
> +    wayland-protocols
> +    wayland
> +    libffi

Please split the packages ready for cross compilation.
