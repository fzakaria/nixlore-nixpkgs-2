From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Thu, 10 Aug 2023 16:59:20 +0000
Message-ID: <247425.rc1290428418@nixpkgs.nixlore.dev>
In-Reply-To: <247425.rc1290401227@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.rc1290401227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1290428418
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -47,6 +48,7 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.IOKit
>      darwin.apple_sdk.frameworks.MediaPlayer
>      darwin.apple_sdk.frameworks.Security
> +    SystemConfiguration

Thanks, I was unsure if this prefix was as needed, but thought the other package build well without it.. sorry for the fuzz.
