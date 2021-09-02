From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Thu, 02 Sep 2021 13:57:19 +0000
Message-ID: <135479.rc701109689@nixpkgs.nixlore.dev>
In-Reply-To: <135479.patch.e8b6e35ff259@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.patch.e8b6e35ff259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r701109689
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/livesplit-core/default.nix b/pkgs/development/libraries/livesplit-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, rustPlatform
> +, dynamicLib ? true
> +, generateBindings ? true
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "livesplit-core";
> +  version = "unstable-2021-08-23";

Please either use a stable version or add a comment that explains why we package the unstable one.
