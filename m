From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.8 -> 0.9
Date: Tue, 22 Aug 2023 05:33:44 +0000
Message-ID: <250358.rc1300963199@nixpkgs.nixlore.dev>
In-Reply-To: <250358.patch.eb96603c38a7@nixpkgs.nixlore.dev>
References: <250358@nixpkgs.nixlore.dev> <250358.patch.eb96603c38a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250358#discussion_r1300963199
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb-plugins/hardwaresync/default.nix b/pkgs/applications/misc/openrgb-plugins/hardwaresync/default.nix
> @@ -14,28 +14,15 @@
> [...]
>      repo = "OpenRGBHardwareSyncPlugin";
>      rev = "release_${version}";
> -    hash = "sha256-P+IitP8pQLUkBdMfcNw4fOggqyFfg6lNlnSfUGjddzo=";
> +    hash = "sha256-3sQFiqmXhuavce/6v3XBpp6PAduY7t440nXfbfCX9a0=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

`fetchpatch` is unused now, remove it from the inputs
