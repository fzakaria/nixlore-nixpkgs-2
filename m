From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credslayer: init at 0.1.2
Date: Wed, 31 Mar 2021 23:48:27 +0000
Message-ID: <118127.rc605290318@nixpkgs.nixlore.dev>
In-Reply-To: <118127.rc604969997@nixpkgs.nixlore.dev>
References: <118127@nixpkgs.nixlore.dev> <118127.rc604969997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118127#discussion_r605290318
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/credslayer/default.nix b/pkgs/tools/security/credslayer/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +, tshark

`tshark` showed [up](https://search.nixos.org/packages?channel=unstable&show=tshark&from=0&size=50&sort=relevance&query=tshark).

I have changed it to `wireshark-cli`.
