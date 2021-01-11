From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Mon, 11 Jan 2021 12:15:56 +0000
Message-ID: <108990.rc555006394@nixpkgs.nixlore.dev>
In-Reply-To: <108990.rc554790967@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.rc554790967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r555006394
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "koules";
> +  version = "1.4";
> +
> +  src = fetchurl {

Good idea! Thanks, will do that!
