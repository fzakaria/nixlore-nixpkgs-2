From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Mon, 20 Nov 2023 15:01:33 +0000
Message-ID: <252913.rc1399330868@nixpkgs.nixlore.dev>
In-Reply-To: <252913.patch.36248560bdd0@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev> <252913.patch.36248560bdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#discussion_r1399330868
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chiapos/default.nix b/pkgs/development/python-modules/chiapos/default.nix
> @@ -16,21 +18,27 @@
>  
>  buildPythonPackage rec {
>    pname = "chiapos";
> -  version = "1.0.11";
> +  version = "2.0.2";

```suggestion
  version = "2.0.2";
  pyproject = true;

```
