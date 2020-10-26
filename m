From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Mon, 26 Oct 2020 01:22:27 +0000
Message-ID: <101569.rc511679026@nixpkgs.nixlore.dev>
In-Reply-To: <101569.patch.fefda2dd989b@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.patch.fefda2dd989b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511679026
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bombono/default.nix b/pkgs/applications/video/bombono/default.nix
> @@ -38,17 +56,17 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      gtk2 gtkmm2 mjpegtools libdvdread dvdauthor boost dvdplusrwtools
> -    libxmlxx ffmpeg_3 enca
> -    ];
> +    libxmlxx ffmpeg_3 enca

```suggestion
    libxmlxx ffmpeg_3 enca
```
