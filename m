From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cbqn: 0.2.0 -> 0.3.0
Date: Sat, 20 May 2023 00:45:18 +0000
Message-ID: <232821.rc1199511824@nixpkgs.nixlore.dev>
In-Reply-To: <232821.patch.15e880fc1cea@nixpkgs.nixlore.dev>
References: <232821@nixpkgs.nixlore.dev> <232821.patch.15e880fc1cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232821#discussion_r1199511824
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix b/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix
> @@ -7,13 +7,13 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "bqn";
> -  version = "0.pre+date=2023-05-09";
> +  version = "0.pre+date=2023-05-17";

Please change this to the `unstable-YYYY-MM-DD` format.
