From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hqplayer-desktop: update tarball location and misc improvement
Date: Fri, 05 May 2023 20:31:59 +0000
Message-ID: <230019.rc1186479227@nixpkgs.nixlore.dev>
In-Reply-To: <230019.patch.ee81b0347bed@nixpkgs.nixlore.dev>
References: <230019@nixpkgs.nixlore.dev> <230019.patch.ee81b0347bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230019#discussion_r1186479227
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hqplayer-desktop/default.nix b/pkgs/applications/audio/hqplayer-desktop/default.nix
> @@ -1,11 +1,13 @@
>  { mkDerivation
>  , alsa-lib
>  , autoPatchelfHook
> +, evince
>  , fetchurl
>  , flac
>  , gcc11

You need to move to `gcc12` for the newer version
