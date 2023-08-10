From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Thu, 10 Aug 2023 16:39:18 +0000
Message-ID: <247425.rc1290405897@nixpkgs.nixlore.dev>
In-Reply-To: <247425.rc1290401227@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.rc1290401227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1290405897
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -47,6 +48,7 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.IOKit
>      darwin.apple_sdk.frameworks.MediaPlayer
>      darwin.apple_sdk.frameworks.Security
> +    SystemConfiguration

I fixed it myself.
