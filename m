From: "Eken-beep" <Eken-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sat, 04 Mar 2023 07:49:59 +0000
Message-ID: <218300.rc1125414159@nixpkgs.nixlore.dev>
In-Reply-To: <218300.rc1125283788@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev> <218300.rc1125283788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#discussion_r1125414159
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = version;
> +    hash = "sha256-mS4qgf2sjgswasZXsmnbIWlqVv+Murvx1/ob0G3xsws=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson cmake ninja ];
> +  buildInputs = [ cairo pango wayland wayland-protocols libxkbcommon scdoc ];
> +
> +  meta = with lib; {

Who should i set as maintainer? Myself?
