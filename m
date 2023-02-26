From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Sun, 26 Feb 2023 23:22:52 +0000
Message-ID: <217424.rc1118172212@nixpkgs.nixlore.dev>
In-Reply-To: <217424.patch.c068047330d4@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.patch.c068047330d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1118172212
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -1,25 +1,38 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "carla";
> -  version = "2.5.1";
> +  version = "2.5.3";
>  
>    src = fetchFromGitHub {
> -    owner = "falkTX";
> +    owner = "falktx";

why was this changed?
