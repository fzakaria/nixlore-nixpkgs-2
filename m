From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugins.fzf-fish: init at 5.6
Date: Tue, 09 Mar 2021 13:27:48 +0000
Message-ID: <115519.rc590367400@nixpkgs.nixlore.dev>
In-Reply-To: <115519.rc590358329@nixpkgs.nixlore.dev>
References: <115519@nixpkgs.nixlore.dev> <115519.rc590358329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115519#discussion_r590367400
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -4,10 +4,17 @@ lib.makeScope newScope (self: with self; {
> [...]
>    buildFishPlugin = callPackage ./build-fish-plugin.nix { };
>  
> +  clownfish = callPackage ./clownfish.nix { };
> +
> +  # Fishtape 2.x and 3.x aren't compatible,
> +  # but both versions are used in the tests of different other plugins.
>    fishtape = callPackage ./fishtape.nix { };
> +  fishtape3 = callPackage ./fishtape3.nix { };

Amended.
