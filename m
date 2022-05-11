From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/tools/wayland: enable strictDeps
Date: Wed, 11 May 2022 20:10:48 +0000
Message-ID: <172186.rc870706206@nixpkgs.nixlore.dev>
In-Reply-To: <172186.rc870699306@nixpkgs.nixlore.dev>
References: <172186@nixpkgs.nixlore.dev> <172186.rc870699306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172186#discussion_r870706206
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wdomirror/default.nix b/pkgs/tools/wayland/wdomirror/default.nix
> @@ -20,18 +21,19 @@ stdenv.mkDerivation {
> [...]
> -  buildInputs = [ wayland ];
> -
>    patches = [
>      # https://github.com/progandy/wdomirror/pull/7
> -    (fetchurl {
> +    (fetchpatch {
>        url = "https://github.com/progandy/wdomirror/commit/142632208e9ea2b4a4ebd784532efdb8cad7b87c.patch";
>        hash = "sha256-z6/8q2vOtmlGFbDVG5BVWWbLQT8kBvJXT9/oZkWS9gw=";

Yeah, I do get `sha256-MG71IEwRAjjacAkRoB7Tn45+FbY7LAqTDkVJkoWuQUU=` as new hash.
