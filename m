From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Mon, 13 Feb 2023 10:01:18 +0000
Message-ID: <213896.rc1104233201@nixpkgs.nixlore.dev>
In-Reply-To: <213896.patch.84bde7965476@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.patch.84bde7965476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1104233201
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -2,17 +2,15 @@
>  
>  mkDerivation rec {
>    pname = "cubical";
> -  version = "0.4";
> +  version = "0.5pre6b1ce0";

Why are you not using unstable here, but in the other package(s)?
