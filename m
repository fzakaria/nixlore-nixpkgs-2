From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: support cross
Date: Wed, 22 Feb 2023 18:09:28 +0000
Message-ID: <217701.rc1114741837@nixpkgs.nixlore.dev>
In-Reply-To: <217701.patch.7de760af6ce9@nixpkgs.nixlore.dev>
References: <217701@nixpkgs.nixlore.dev> <217701.patch.7de760af6ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217701#discussion_r1114741837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
> @@ -29,9 +30,12 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [
>      "-Dudevdir=${placeholder "out"}/lib/udev"
> -    (lib.mesonBool "introspection" withIntrospection)
> +    (lib.mesonBool "introspection" true)

This is enabled by default.
