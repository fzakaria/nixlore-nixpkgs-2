From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sun, 07 Aug 2022 10:00:43 +0000
Message-ID: <185427.rc939640670@nixpkgs.nixlore.dev>
In-Reply-To: <185427.rc939551913@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.rc939551913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939640670
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "cinny-desktop";
> +  version = "2.0.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cinnyapp/cinny-desktop/releases/download/v${version}/cinny_${version}_amd64.deb";

Tauri doesn't seem to offer the possibility to build basic binaries but only AppImage or Debian package on Linux.
