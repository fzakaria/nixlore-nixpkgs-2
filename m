From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-helium: init at 1.5.8
Date: Tue, 12 Sep 2023 19:05:23 +0000
Message-ID: <251902.rc1323447820@nixpkgs.nixlore.dev>
In-Reply-To: <251902.rc1323434299@nixpkgs.nixlore.dev>
References: <251902@nixpkgs.nixlore.dev> <251902.rc1323434299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251902#discussion_r1323447820
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tau-helium/default.nix b/pkgs/data/themes/tau-helium/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meson,
> +  dart-sass,
> +  ninja
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tau-helium";
> +  version = "1.5.5";

@Lord-Valen ok, will bump the version
