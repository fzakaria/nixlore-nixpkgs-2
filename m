From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliscord: init at unstable-2020-12-08
Date: Wed, 10 Nov 2021 06:21:05 +0000
Message-ID: <145280.rc746278188@nixpkgs.nixlore.dev>
In-Reply-To: <145280.patch.904ff72dc6b0@nixpkgs.nixlore.dev>
References: <145280@nixpkgs.nixlore.dev> <145280.patch.904ff72dc6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145280#discussion_r746278188
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cliscord/default.nix b/pkgs/misc/cliscord/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, rustPlatform, openssl, pkg-config, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cliscord";
> +  version = "unstable-2020-12-08";
> +
> +  src = fetchFromGitHub {
> +    owner = "somebody1234";

lol
