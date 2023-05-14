From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.8.1 -> 1.10.6; unbreak
Date: Sun, 14 May 2023 18:58:13 +0000
Message-ID: <231806.rc1193193636@nixpkgs.nixlore.dev>
In-Reply-To: <231806.rc1193160822@nixpkgs.nixlore.dev>
References: <231806@nixpkgs.nixlore.dev> <231806.rc1193160822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231806#discussion_r1193193636
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -28,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
>    nativeBuildInputs = [
>      libelf
>      nasm
> +    pahole

Thanks! I was not aware that `kernel.moduleBuildDependencies` was preferable to `pahole`.
