From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-tuna: init at 1.9.6
Date: Fri, 16 Jun 2023 06:23:05 +0000
Message-ID: <237813.rc1231826188@nixpkgs.nixlore.dev>
In-Reply-To: <237813.patch.35881fdd9de7@nixpkgs.nixlore.dev>
References: <237813@nixpkgs.nixlore.dev> <237813.patch.35881fdd9de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237813#discussion_r1231826188
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, taglib
> +, dbus
> +, pkg-config
> +, qtbase
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should replace rec with the finalAttrs pattern. See an implementation here: https://github.com/NixOS/nixpkgs/pull/237742
