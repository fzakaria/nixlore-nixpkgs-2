From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: 0.5.6 -> 0.5.7
Date: Sun, 31 Jan 2021 13:48:43 +0000
Message-ID: <111386.rc567429155@nixpkgs.nixlore.dev>
In-Reply-To: <111386.patch.4cdfe50ce09d@nixpkgs.nixlore.dev>
References: <111386@nixpkgs.nixlore.dev> <111386.patch.4cdfe50ce09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111386#discussion_r567429155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.IOKit;

darwin should not be used as an input. Instead IOKit should be inputed and inherited in top-level.
