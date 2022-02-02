From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: add package
Date: Wed, 02 Feb 2022 22:02:51 +0000
Message-ID: <157890.rc798049995@nixpkgs.nixlore.dev>
In-Reply-To: <157890.patch.62ce6f2c9d79@nixpkgs.nixlore.dev>
References: <157890@nixpkgs.nixlore.dev> <157890.patch.62ce6f2c9d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157890#discussion_r798049995
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22113,7 +22113,9 @@ with pkgs;
>    inherit (callPackages ../servers/unifi { })
>      unifiLTS
>      unifi5
> -    unifi6;
> +    unifi6
> +    unifi7;
> +
>    unifi = unifi6;

is unifi7 stable enougth to be default?
