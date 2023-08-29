From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parsec-bin: update runtime dependencies
Date: Tue, 29 Aug 2023 18:22:46 +0000
Message-ID: <248744.rc1309199765@nixpkgs.nixlore.dev>
In-Reply-To: <248744.patch.3b8331a9986b@nixpkgs.nixlore.dev>
References: <248744@nixpkgs.nixlore.dev> <248744.patch.3b8331a9986b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248744#discussion_r1309199765
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34393,6 +34393,7 @@ with pkgs;
>  
>    parsec-bin = callPackage ../applications/misc/parsec/bin.nix {
>      ffmpeg = ffmpeg_4;
> +    libjpeg8 = libjpeg.override { enableJpeg8 = true; };

This is used >2 times, we should make this a top-level attribute.
