From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Tue, 11 Jul 2023 09:30:19 +0000
Message-ID: <241537.rc1259472087@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1253368897@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1253368897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1259472087
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,23 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "AnyQt";

Please remember to change this as well.
