From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.9.11 -> 2.0.0
Date: Fri, 01 Oct 2021 16:08:16 +0000
Message-ID: <140135.rc720371309@nixpkgs.nixlore.dev>
In-Reply-To: <140135.patch.b2bdfd67eb91@nixpkgs.nixlore.dev>
References: <140135@nixpkgs.nixlore.dev> <140135.patch.b2bdfd67eb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140135#discussion_r720371309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
> @@ -14,11 +14,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "kea";
> -  version = "1.9.11";
> +  version = "2.0.0"; # only even minor versions are stable

Maybe add that to the update script via evenodd policy. Gnome uses that a lot.
