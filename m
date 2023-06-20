From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: 3.8.6 -> 3.9.2
Date: Tue, 20 Jun 2023 15:56:42 +0000
Message-ID: <238746.rc1235479842@nixpkgs.nixlore.dev>
In-Reply-To: <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev> <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746#discussion_r1235479842
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
> @@ -28,7 +28,7 @@ in javaPackages.mavenfod {
>  
>    # Tests need a running Xorg.
>    mvnParameters = "-DskipTests";
> -  mvnHash = "sha256-Bq02zyOZjah5jtFBEvE+Xif6aAAwPiuP5sUL42V8dUs=";
> +  mvnHash = "sha256-ajrHnaiJS7ZnR9BjLaXK2bnAKCp5UWQqYpjWbz3z6bw=";

(note to self) This package is up-to-date and I opened a PR to enforce all maven plugin versions to be set. With the next update of this package, the hash should no longer be affected by the Maven version.
