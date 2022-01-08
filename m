From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: fix repology problems and remove abandoned/deleted packages (1)
Date: Sat, 08 Jan 2022 11:33:04 +0000
Message-ID: <153809.rc780660224@nixpkgs.nixlore.dev>
In-Reply-To: <153809.patch.f2a8126dcc0b@nixpkgs.nixlore.dev>
References: <153809@nixpkgs.nixlore.dev> <153809.patch.f2a8126dcc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153809#discussion_r780660224
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/argtable/default.nix b/pkgs/development/libraries/argtable/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://argtable.org";
> +    homepage = "https://github.com/argtable/argtable3";

`https://www.argtable.org/` ?
