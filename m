From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Fri, 07 May 2021 21:21:30 +0000
Message-ID: <122107.rc628536207@nixpkgs.nixlore.dev>
In-Reply-To: <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628536207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -138,8 +138,8 @@ in
>    gitolite = handleTest ./gitolite.nix {};
>    gitolite-fcgiwrap = handleTest ./gitolite-fcgiwrap.nix {};
>    glusterfs = handleTest ./glusterfs.nix {};
> -  gnome3 = handleTest ./gnome3.nix {};
> -  gnome3-xorg = handleTest ./gnome3-xorg.nix {};
> +  gnome = handleTest ./gnome.nix {};

Does the test name need to be updated in Hydra job? Or is `nixos/release-combined.nix` enough?
