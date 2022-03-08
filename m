From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Tue, 08 Mar 2022 12:30:24 +0000
Message-ID: <161052.rc821616869@nixpkgs.nixlore.dev>
In-Reply-To: <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r821616869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,85 @@
> [...]
>    buildInputs = [
> -    libpng
> +    ffmpeg
> +    x264
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    ApplicationServices
> +    Carbon
> +    Cocoa

```suggestion
    Cocoa
    VideoToolbox
```
