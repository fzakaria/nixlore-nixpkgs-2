From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 16:46:15 +0000
Message-ID: <147136.rc755324227@nixpkgs.nixlore.dev>
In-Reply-To: <147136.rc755270098@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.rc755270098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755324227
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12342,6 +12342,7 @@ with pkgs;
>      });
>    graalvm11-ce = graalvmCEPackages.graalvm11-ce;
>    graalvm17-ce = graalvmCEPackages.graalvm17-ce;
> +  buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };

That's true. Neither option is that great here, really.
