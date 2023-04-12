From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: fix encryption
Date: Wed, 12 Apr 2023 18:17:53 +0000
Message-ID: <225286.rc1164489620@nixpkgs.nixlore.dev>
In-Reply-To: <225286.patch.2741fe2ac110@nixpkgs.nixlore.dev>
References: <225286@nixpkgs.nixlore.dev> <225286.patch.2741fe2ac110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225286#discussion_r1164489620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -8,18 +8,19 @@
> [...]
>      aarch64-linux = "linux-arm64";
>    };
>  in
> -stdenv.mkDerivation {
> -  inherit version;
> +stdenv.mkDerivation rec {
> +  version = "1.10.0";
>    name = "fluffychat";

this should be pname
