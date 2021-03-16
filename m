From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:35:30 +0000
Message-ID: <116493.rc595126839@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594959091@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594959091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595126839
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/build-kodi-binary-addon.nix b/pkgs/applications/video/kodi/build-kodi-binary-addon.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, toKodiAddon, addonDir, cmake, kodi, kodi-platform, libcec_platform }:
> +{ name ? "${attrs.pname}-${attrs.version}"

Copy/paste of the `python` module. I assume the flexibility is "worth it". Will leave as is.
