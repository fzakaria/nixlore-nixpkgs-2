From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: init at 1.0.0
Date: Sat, 06 Jun 2020 17:47:44 +0000
Message-ID: <89262.rc436287284@nixpkgs.nixlore.dev>
In-Reply-To: <89262.rc436004162@nixpkgs.nixlore.dev>
References: <89262@nixpkgs.nixlore.dev> <89262.rc436004162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89262#discussion_r436287284
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -39,7 +39,7 @@
>  , libpngSupport      ? true,           libpng        ? null
>  , pulseSupport       ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
>  , rubberbandSupport  ? stdenv.isLinux, rubberband    ? null
> -, sambaSupport       ? stdenv.isLinux, samba         ? null
> +, sambaSupport       ? false,          samba         ? null

Applied and amended. Thanks for the suggestion!
