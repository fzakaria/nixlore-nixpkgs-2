From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: enable generation of thumbnailer file
Date: Sat, 26 Dec 2020 21:47:22 +0000
Message-ID: <107632.rc549034735@nixpkgs.nixlore.dev>
In-Reply-To: <107632.patch.6a4695b758e3@nixpkgs.nixlore.dev>
References: <107632@nixpkgs.nixlore.dev> <107632.patch.6a4695b758e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107632#discussion_r549034735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
> @@ -14,11 +14,12 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
