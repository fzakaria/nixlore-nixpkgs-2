From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Sun, 22 Aug 2021 16:31:32 +0000
Message-ID: <135284.rc693526090@nixpkgs.nixlore.dev>
In-Reply-To: <135284.patch.525846372100@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.patch.525846372100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r693526090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "weylus";
> +  version = "0.11.2";
> +
> +  src = fetchzip {
> +    url = "https://github.com/H-M-H/Weylus/releases/download/v${version}/linux.zip";

Why are we not building from source? Rust shouldn't be to hard.
