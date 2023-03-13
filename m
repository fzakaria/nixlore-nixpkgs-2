From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Mon, 13 Mar 2023 19:19:48 +0000
Message-ID: <221007.rc1134510403@nixpkgs.nixlore.dev>
In-Reply-To: <221007.r1337786522@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev> <221007.r1337786522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1134510403
X-GitHub-Login: RaitoBezarius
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

no need for a newline here
