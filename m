From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 18 Jun 2020 22:40:51 +0000
Message-ID: <89493.rc442539524@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc442536058@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc442536058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r442539524
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

I'm unfamiliar with this command and didn't see it in the Nix Pills or contributing packages guide. So I'm in no position to debate it. Do you have any documentation that could help here?
