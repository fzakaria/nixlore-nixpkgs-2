From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:14:56 +0000
Message-ID: <200145.rc1017072922@nixpkgs.nixlore.dev>
In-Reply-To: <200145.patch.568398e3381b@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.patch.568398e3381b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017072922
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
> @@ -3,26 +3,41 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/chipsalliance/UHDM/commit/ad60fdb65a7c49fdc8ee3fffdca791f9364af4f5.patch";
> +      sha256 = "sha256-IkwnepWWmBychJ0mu+kaddUEc9jkldIRq+GyJkhrO8A=";
> +      name = "allow-local-gtest.patch";
> +    })
> +  ];
> +



Why do we need this? When can we remove this again?

A comment would be helpful.
