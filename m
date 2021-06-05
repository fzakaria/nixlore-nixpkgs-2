From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torus-trooper: init at 0.22
Date: Sat, 05 Jun 2021 19:38:59 +0000
Message-ID: <125651.rc646028013@nixpkgs.nixlore.dev>
In-Reply-To: <125651.rc645644132@nixpkgs.nixlore.dev>
References: <125651@nixpkgs.nixlore.dev> <125651.rc645644132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125651#discussion_r646028013
X-GitHub-Login: fgaz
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

I wrote them an email, and I'll update the package when I hear back from them. We have the hash, so this isn't a blocker, right?
