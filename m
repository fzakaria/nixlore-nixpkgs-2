From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torus-trooper: init at 0.22
Date: Sat, 05 Jun 2021 19:27:47 +0000
Message-ID: <125651.rc646026954@nixpkgs.nixlore.dev>
In-Reply-To: <125651.rc645644132@nixpkgs.nixlore.dev>
References: <125651@nixpkgs.nixlore.dev> <125651.rc645644132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125651#discussion_r646026954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/torus-trooper/default.nix b/pkgs/games/torus-trooper/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +in stdenv.mkDerivation {
> +  pname = "torus-trooper";
> +  version = "0.22";
> +
> +  src =
> +    (fetchurl {
> +      url = "http://abagames.sakura.ne.jp/windows/tt0_22.zip";

Yeah that works but https everywhere did not like it.

Can you write upstream to fix their https?
