From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 20:31:31 +0000
Message-ID: <219548.rc1134582914@nixpkgs.nixlore.dev>
In-Reply-To: <219548.patch.dc9f7e5adab4@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev> <219548.patch.dc9f7e5adab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#discussion_r1134582914
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libliftoff/default.nix b/pkgs/development/libraries/libliftoff/default.nix
> @@ -5,14 +5,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libliftoff";
> -  version = "0.3.0";
> +  version = "0.4.0";

You can safely bump this to 0.4.1 (I've already tested it)
