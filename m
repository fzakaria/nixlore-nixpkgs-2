From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Tue, 27 Apr 2021 10:16:27 +0000
Message-ID: <120802.rc621070809@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.27525f6c4d2d@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.27525f6c4d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r621070809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/kid3/default.nix b/pkgs/applications/audio/kid3/default.nix
> @@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    homepage = "http://kid3.sourceforge.net/";

```suggestion
    homepage = "https://kid3.kde.org/";
```
