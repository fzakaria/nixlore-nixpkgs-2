From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: support cross
Date: Thu, 09 Mar 2023 20:13:35 +0000
Message-ID: <217701.rc1131540921@nixpkgs.nixlore.dev>
In-Reply-To: <217701.rc1114742924@nixpkgs.nixlore.dev>
References: <217701@nixpkgs.nixlore.dev> <217701.rc1114742924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217701#discussion_r1131540921
X-GitHub-Login: Mindavi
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
> +    (lib.mesonBool "man" withDocs)

I did, thanks for mentioning.
