From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:49:03 +0000
Message-ID: <213222.rc1090151453@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.7d8b0f0bb1bf@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.7d8b0f0bb1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090151453
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zipfile2/default.nix b/pkgs/development/python-modules/zipfile2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "zipfile2";
> +  version = "0.0.12";
> +
> +  doCheck = false;

same here
