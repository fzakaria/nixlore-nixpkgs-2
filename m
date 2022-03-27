From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgpod: reduce propagated libraries, cleanup
Date: Sun, 27 Mar 2022 14:23:42 +0000
Message-ID: <165949.rc835915168@nixpkgs.nixlore.dev>
In-Reply-To: <165949.patch.9f034e5d188c@nixpkgs.nixlore.dev>
References: <165949@nixpkgs.nixlore.dev> <165949.patch.9f034e5d188c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165949#discussion_r835915168
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
> @@ -65,6 +61,10 @@ stdenv.mkDerivation rec {
>      postgresql
>    ];
>  
> +  propagatedBuildInputs = [
> +    libxml2

`lib/pkgconfig/libgda-5.0.pc`: `Requires: gobject-2.0 gthread-2.0 libxml-2.0`
