From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Mon, 21 Mar 2022 17:01:31 +0000
Message-ID: <117126.rc831338062@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc830990382@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc830990382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r831338062
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -287,6 +287,7 @@ in
>    man = handleTest ./man.nix {};
>    mariadb-galera = handleTest ./mysql/mariadb-galera.nix {};
>    mastodon = handleTestOn ["x86_64-linux" "i686-linux" "aarch64-linux"] ./web-apps/mastodon.nix {};
> +  mastodon-extdb = handleTestOn ["x86_64-linux" "i686-linux" "aarch64-linux"] ./web-apps/mastodon-extdb.nix {};

Both would be fine for me!
