From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: update locale path patch
Date: Tue, 16 Aug 2022 23:13:03 +0000
Message-ID: <186521.rc947319691@nixpkgs.nixlore.dev>
In-Reply-To: <186521.rc946750086@nixpkgs.nixlore.dev>
References: <186521@nixpkgs.nixlore.dev> <186521.rc946750086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186521#discussion_r947319691
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
> @@ -41,11 +41,6 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      patchShebangs .

I think we can get away with just patching the build script for translation files, since the rest are not invoked during build
