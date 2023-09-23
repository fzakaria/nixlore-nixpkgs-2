From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: 3.43.1 -> 3.44.4
Date: Sat, 23 Sep 2023 17:43:24 +0000
Message-ID: <255751.rc1335047932@nixpkgs.nixlore.dev>
In-Reply-To: <255751.patch.97889ed42355@nixpkgs.nixlore.dev>
References: <255751@nixpkgs.nixlore.dev> <255751.patch.97889ed42355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255751#discussion_r1335047932
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
> @@ -51,7 +51,7 @@ buildPythonPackage rec {
>      owner = "gradio-app";
>      repo = "gradio";
>      #rev = "refs/tags/v${gradio.version}";
> -    rev = "ba4c6d9e65138c97062d1757d2a588c4fc449daa"; # v3.43.1 is not tagged...
> +    rev = "51a0a2e5578329d77c507725feb2c9c30b59deb7"; # v3.44.4 is not tagged...
>      sparseCheckout = [ "client/python" ];
>      hash = "sha256-savka4opyZKSWPeBqc2LZqvwVXLYIZz5dS1OWJSwvHo=";

Doesn't the hash change?
