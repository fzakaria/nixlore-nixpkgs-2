From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Waydroid
Date: Sun, 03 Oct 2021 16:48:49 +0000
Message-ID: <140200.rc720855272@nixpkgs.nixlore.dev>
In-Reply-To: <140200.patch.0aeb28e566ed@nixpkgs.nixlore.dev>
References: <140200@nixpkgs.nixlore.dev> <140200.patch.0aeb28e566ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140200#discussion_r720855272
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgbinder/default.nix b/pkgs/development/libraries/libgbinder/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    glib.dev

I don't think specifying the .dev output is necessary here.
