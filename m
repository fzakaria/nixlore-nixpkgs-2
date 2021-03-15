From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Mon, 15 Mar 2021 22:43:19 +0000
Message-ID: <116460.rc594732869@nixpkgs.nixlore.dev>
In-Reply-To: <116460.patch.5069b4da474d@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.patch.5069b4da474d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r594732869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26716,6 +26660,62 @@ in
> [...]
> +
> +  xmage = callPackage ../games/xmage { };
> +
> +  flare = callPackage ../games/flare {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa;
> +  };
> +
>    abbaye-des-morts = callPackage ../games/abbaye-des-morts { };

And games start from a here again? Maybe this should be moved to another PR.
