From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vopono: init at 0.8.6
Date: Sun, 17 Oct 2021 22:28:39 +0000
Message-ID: <141989.rc730486733@nixpkgs.nixlore.dev>
In-Reply-To: <141989.patch.8930e39c11d9@nixpkgs.nixlore.dev>
References: <141989@nixpkgs.nixlore.dev> <141989.patch.8930e39c11d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141989#discussion_r730486733
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vopono/default.nix b/pkgs/tools/networking/vopono/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "vopono";
> +  version = "0.8.6";
> +
> +  src = fetchCrate {

TIL.
