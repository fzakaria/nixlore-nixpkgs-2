From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.dvc-studio-client: 0.11.0 -> 0.12.0, python311Packages.dvc-data: 2.11.0 -> 2.12.1
Date: Mon, 07 Aug 2023 16:03:28 +0000
Message-ID: <247667.rc1286091503@nixpkgs.nixlore.dev>
In-Reply-To: <247667.patch.4d1ef26f5ae7@nixpkgs.nixlore.dev>
References: <247667@nixpkgs.nixlore.dev> <247667.patch.4d1ef26f5ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247667#discussion_r1286091503
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvc-data/default.nix b/pkgs/development/python-modules/dvc-data/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "dvc-data";
> -  version = "2.11.0";
> +  version = "2.12.0";

While reviewing, I noticed that version 2.12.1 was [just release](https://github.com/iterative/dvc-data/releases/tag/2.12.1).
