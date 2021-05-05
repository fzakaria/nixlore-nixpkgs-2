From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyialarm: init at 1.5
Date: Wed, 05 May 2021 23:18:33 +0000
Message-ID: <121837.rc626978588@nixpkgs.nixlore.dev>
In-Reply-To: <121837.rc626896338@nixpkgs.nixlore.dev>
References: <121837@nixpkgs.nixlore.dev> <121837.rc626896338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121837#discussion_r626978588
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyialarm/default.nix b/pkgs/development/python-modules/pyialarm/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, dicttoxml
> +, fetchFromGitHub
> +, pythonOlder
> +, xmltodict

Yeah, it's not incorrect, hence the approval. I think it makes sense to me logically to see arguments grouped roughly by how they're used, which was helpful for me when looking at example packages when getting started, but nothing wrong with your way.
