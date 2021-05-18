From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: 784-october-preview -> 822-december-preview
Date: Tue, 18 May 2021 10:16:29 +0000
Message-ID: <121806.rc634242619@nixpkgs.nixlore.dev>
In-Reply-To: <121806.rc633941617@nixpkgs.nixlore.dev>
References: <121806@nixpkgs.nixlore.dev> <121806.rc633941617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121806#discussion_r634242619
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -35,25 +35,30 @@ let
> [...]
> -
> +  # TODO https://github.com/OpenXRay/GameSpy/pull/6, check if merged in version > 822
> +  # Fixes format hardening
>    patches = [
>      (fetchpatch {
> -      url = "https://github.com/OpenXRay/xray-16/commit/4532cba11e98808c92e56e246188863261ef9201.patch";
> -      sha256 = "1hrm4rkkg946ai95krzpf3isryzbb2vips63gxf481plv4vlcfc9";
> +      url = "https://github.com/OpenXRay/GameSpy/pull/6/commits/155af876281f5d94f0142886693314d97deb2d4c.patch";

I don't like that format, it requires an extra comment with a link to the PR to properly track the merge status. The ".patch"-less commit link just tells you "this commit doesn't belong to any branch on this repository".
