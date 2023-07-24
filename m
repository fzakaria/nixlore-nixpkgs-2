From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Mon, 24 Jul 2023 07:19:38 +0000
Message-ID: <245067.rc1271848113@nixpkgs.nixlore.dev>
In-Reply-To: <245067.rc1271546949@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.rc1271546949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1271848113
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,34 +1,72 @@
> [...]
> +, rapidjson
> +, pugixml
> +}:
>  
>  stdenv.mkDerivation {
>    pname = "emulationstation";
> -  version = "2.0.1a";
> +  version = "2.12.0rp-dev";

How does "being present" manifest? I used what is printed in `--version`
