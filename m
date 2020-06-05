From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: init at 1.0.0
Date: Fri, 05 Jun 2020 15:39:09 +0000
Message-ID: <89262.rc436004162@nixpkgs.nixlore.dev>
In-Reply-To: <89262.patch.5930a0ea4495@nixpkgs.nixlore.dev>
References: <89262@nixpkgs.nixlore.dev> <89262.patch.5930a0ea4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89262#discussion_r436004162
X-GitHub-Login: doronbehar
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

```suggestion
# NOTE: samba support should be removed on the next mpv release, see also:
# https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636424362
# Please remove this line on the next mpv release.
, sambaSupport       ? false,          samba         ? null
```
