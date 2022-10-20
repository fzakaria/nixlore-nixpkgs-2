From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Thu, 20 Oct 2022 17:17:28 +0000
Message-ID: <194232.rc1000912224@nixpkgs.nixlore.dev>
In-Reply-To: <194232.patch.a06429504b67@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.patch.a06429504b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1000912224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -48,23 +48,15 @@ let
> [...]
>    src = fetchurl {
>      url = "https://poppler.freedesktop.org/poppler-${version}.tar.xz";
> -    sha256 = "sha256-tJMyhyFALyXLdSP5zcL318WfRa2Zm951xjyQYE2w8gs=";
> +    sha256 = "sha256-16j3SCETWcrbd0uj4Y7NpkZLNAJwRcBkjrMNWFKkHi4=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

You can also drop `fetchpatch` from the arguments.
