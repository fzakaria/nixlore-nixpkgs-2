From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Wed, 10 Jun 2020 02:35:25 +0000
Message-ID: <89493.rc437826736@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc435589340@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc435589340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r437826736
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "wait-for-it";

Would this affect say, `nix-shell -p`? I'd assume users what the least surprise here, and typing `nix-shell -p wait-for-it-unstable` is certainly more obscure than `nix-shell -p wait-for-it`.

Please let me know!
