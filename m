From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Sun, 30 Oct 2022 14:15:24 +0000
Message-ID: <194232.rc1008872106@nixpkgs.nixlore.dev>
In-Reply-To: <194232.rc1008870787@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.rc1008870787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1008872106
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -54,6 +57,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      alsa-lib
> +    cmake

It was when I was testing it. Some compile step moaned about an executable not being found while looking for cmake. Adding it to build inputs fixed it.
I can try and reproduce the problem if you want…
