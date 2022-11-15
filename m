From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 15 Nov 2022 18:28:04 +0000
Message-ID: <117126.rc1023131689@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1022923397@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1022923397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1023131689
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -361,6 +361,7 @@ in {
>    man = handleTest ./man.nix {};
>    mariadb-galera = handleTest ./mysql/mariadb-galera.nix {};
>    mastodon = handleTestOn ["x86_64-linux" "i686-linux" "aarch64-linux"] ./web-apps/mastodon.nix {};
> +  mastodon-ext = handleTestOn ["x86_64-linux" "i686-linux" "aarch64-linux"] ./web-apps/mastodon-ext.nix {};

          362|   mariadb-galera = handleTest ./mysql/mariadb-galera.nix {};
          363|   mastodon = discoverTests (import ./web-apps/mastodon {});
             |                             ^
          364|   matomo = handleTest ./matomo.nix {};
