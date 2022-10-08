From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sml: init at 24d762d
Date: Sat, 08 Oct 2022 20:47:11 +0000
Message-ID: <194815.rc990693639@nixpkgs.nixlore.dev>
In-Reply-To: <194815.patch.1a4173a64c1b@nixpkgs.nixlore.dev>
References: <194815@nixpkgs.nixlore.dev> <194815.patch.1a4173a64c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194815#discussion_r990693639
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11216,6 +11216,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
>  
> +  sml = callPackage ../development/libraries/boost-ext/sml {};

I think sml is a bit generic name. What do you think of using `bext-sml` (like [vcpkg](https://repology.org/project/bext-sml/versions)) or `boost-sml` (like [aur](https://repology.org/project/boost-sml/versions))?
