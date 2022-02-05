From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Sat, 05 Feb 2022 20:32:15 +0000
Message-ID: <158157.rc800097309@nixpkgs.nixlore.dev>
In-Reply-To: <158157.rc799886958@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev> <158157.rc799886958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#discussion_r800097309
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -156,6 +159,10 @@ stdenv.mkDerivation rec {
>      "-DARROW_COMPUTE=ON"
>      "-DARROW_CSV=ON"
>      "-DARROW_DATASET=ON"
> +    "-DARROW_ENGINE=ON"
> +    "-DARROW_FILESYSTEM=ON"
> +    "-DARROW_FLIGHT_SQL=ON"

Hm, I thought I committed this. I must've forced pushed from an older commit. Fixing now.
