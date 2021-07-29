From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add srt support
Date: Thu, 29 Jul 2021 08:33:19 +0000
Message-ID: <131866.rc678942122@nixpkgs.nixlore.dev>
In-Reply-To: <131866.patch.bf0a098d5b94@nixpkgs.nixlore.dev>
References: <131866@nixpkgs.nixlore.dev> <131866.patch.bf0a098d5b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131866#discussion_r678942122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -14,6 +14,7 @@
>  , skins2Support ? !onlyLibVLC, freetype
>  , removeReferencesTo
>  , chromecastSupport ? true, protobuf, libmicrodns
> +, srtSupport ? true, srt

srt is pretty small. We can remove this flag.
