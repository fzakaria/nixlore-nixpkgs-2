From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Wed, 15 Mar 2023 13:23:31 +0000
Message-ID: <221007.rc1137062043@nixpkgs.nixlore.dev>
In-Reply-To: <221007.rc1134510403@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev> <221007.rc1134510403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1137062043
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djhtml/default.nix b/pkgs/development/python-modules/djhtml/default.nix
> @@ -0,0 +1,21 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +

After `fetchPypi` ? It is added automatically by rnix
