From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: 3.2.2 -> 3.3.2
Date: Sun, 29 May 2022 01:36:45 +0000
Message-ID: <175080.rc884197435@nixpkgs.nixlore.dev>
In-Reply-To: <175080.patch.d61ce4445c35@nixpkgs.nixlore.dev>
References: <175080@nixpkgs.nixlore.dev> <175080.patch.d61ce4445c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175080#discussion_r884197435
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -37,64 +39,39 @@
> [...]
>  let
> +  luajit52 = luajit.override { enable52Compat = true; };
>    inherit (lib) optional;
>  in
>  stdenv.mkDerivation rec {
>    pname = "aegisub";
> -  version = "3.2.2";
> +  version = "3.3.2.20220513";

Why the cryptic version number?
